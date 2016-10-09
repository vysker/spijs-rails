class RecipesController < ApplicationController

  before_action :require_active_household

  def index
    @recipes = Recipe.includes(:recipe_tags).where(household_id: current_user.active_household)
    @household = Household.find(current_user.active_household)
    render template: 'recipes/index'
  end

  def show
    @recipe = Recipe.find(params[:id])
    unless @recipe && in_household(@recipe.household_id)
      flash[:error] = 'U maakt geen deel uit van dit huishouden.'
      redirect_to '/recipes'
    end

    @ingredients = RecipeIngredient.includes(:measurement_type).where(recipe_id: @recipe.id)
    @tags = RecipeTag.includes(:tag).where(recipe_id: @recipe.id)
    @steps = RecipeStep.where(recipe_id: @recipe.id)
    render template: 'recipes/show'
  end

  def new
    @recipe = Recipe.new
    render template: 'recipes/new'
  end

  def create
    Recipe.transaction do
      @recipe = Recipe.new(recipe_params.merge(:household_id => current_user.active_household))

      if @recipe.save
        # Our uploader requires the recipe id, so we have to save it first
        @recipe.result_image = params[:result_image] if params[:result_image].present?
        @recipe.save!

        ingredients = Array.wrap(params[:ingredients])
        ingredient_amounts = Array.wrap(params[:ingredient_amounts])
        measurement_types = Array.wrap(params[:measurement_types])

        unless ingredients.empty?
          ingredients.each_with_index do |ing, index|
            unless ing == ''
              RecipeIngredient.create(recipe_id: @recipe.id, ingredient_id: ing, amount: ingredient_amounts[index], measurement_type_id: measurement_types[index])
            end
          end
        end

        steps = Array.wrap(params[:steps]).reject!(&:empty?)
        unless steps.empty?
          steps.each_with_index do |step, index|
            RecipeStep.create(recipe_id: @recipe.id, step: index + 1, text: step)
          end
        end

        tags = Array.wrap(params[:tags]).reject!(&:empty?)
        unless tags.empty?
          tags.each do |tag|
            RecipeTag.create(recipe_id: @recipe.id, tag_id: tag)
          end
        end
      else
        flash[:error] = 'Er is iets mis gegaan bij het aanmaken van het recept.'
        raise ActiveRecord::Rollback, 'Er is iets mis gegaan bij het aanmaken van het recept.'
      end
    end

    flash[:notice] = "Het recept #{@recipe.name} is aangemaakt."
    redirect_to '/recipes'
  end

  def edit
    unless in_household(params[:id])
      flash[:error] = 'U maakt geen deel uit van dit huishouden.'
    end

    @recipe = Recipe.find(params[:id])
    @ingredients = RecipeIngredient.where(recipe_id: params[:id])
    @steps = RecipeStep.where(recipe_id: params[:id])
    @tags = RecipeTag.where(recipe_id: params[:id])
    render template: 'recipes/edit'
  end

  def update
    @recipe = Recipe.find(params[:id])
    if @recipe && in_household(@recipe.household_id)
      Recipe.transaction do
        # Unfortunately CarrierWave (file upload gem) doesn't work when calling @recipe.update_attributes.
        # So we're resorting to the assign_attributes method instead
        @recipe.assign_attributes(recipe_params)
        @recipe.result_image = params[:result_image] if params[:result_image].present?
        @recipe.save!

        # Handle ingredients
        new_ingredients = Array.wrap(params[:ingredients])
        unless new_ingredients.empty?
          ingredient_amounts = Array.wrap(params[:ingredient_amounts])
          measurement_types = Array.wrap(params[:measurement_types])

          new_ingredients.each_with_index.map do |ing, index|
            if ing == ''
              ingredient_amounts.delete(index)
              measurement_types.delete(index)
            end
          end
          new_ingredients.reject!(&:empty?)

          old_ingredients = RecipeIngredient.where(recipe_id: @recipe.id).map(&:ingredient_id) # Get ingredient_ids only

          # Left join ingredients, i.e. get ingredients that are no longer in the recipe
          obsolete_ingredients = old_ingredients - new_ingredients
          # Right join ingredients, i.e. get ingredients that are new to the recipe
          added_ingredients = new_ingredients - old_ingredients
          # Get rid of any dupes
          added_ingredients.uniq!

          # Destroy obsolete ingredients
          RecipeIngredient.where(recipe_id: @recipe.id, ingredient_id: obsolete_ingredients).destroy_all

          added_ingredients_insert = []
          added_ingredients.each_with_index { |ing, index| added_ingredients_insert.push({recipe_id: @recipe.id, ingredient_id: ing, amount: ingredient_amounts[index], measurement_type_id: measurement_types[index]}) }
          RecipeIngredient.create(added_ingredients_insert)
        end

        # Handle steps
        steps = Array.wrap(params[:steps]).reject!(&:empty?)
        unless steps.empty?
          @steps = RecipeStep.where(recipe_id: @recipe.id)

          steps.each_with_index do |step, index|
            if @steps[index]
              @steps[index].text = step
              @steps[index].save
            else
              RecipeStep.create(recipe_id: @recipe.id, step: index + 1, text: step)
            end
          end

          if @steps.length > steps.length
            RecipeStep.where(recipe_id: @recipe.id).where('step > ?', @steps.length - (@steps.length - steps.length)).destroy_all
          end
        end

        # Handle tags
        new_tags = Array.wrap(params[:tags].reject!(&:empty?))
        unless new_tags.empty?
          old_tags = RecipeTag.where(recipe_id: @recipe.id).map(&:tag_id) # Get tag_ids only

          # Left join tags, i.e. get tags that are no longer in the recipe
          obsolete_tags = old_tags - new_tags
          # Right join tags, i.e. get tags that are new to the recipe
          added_tags = new_tags - old_tags
          # Get rid of any dupes
          added_tags.uniq!

          # Destroy obsolete tags
          RecipeTag.where(recipe_id: @recipe.id, tag_id: obsolete_tags).destroy_all

          added_tags_insert = []
          added_tags.each { |tag| added_tags_insert.push({recipe_id: @recipe.id, tag_id: tag}) }
          RecipeTag.create(added_tags_insert)
        end
      end

      flash[:notice] = 'Recept bijgewerkt.'
      redirect_to '/recipes' and return
    end

    flash[:error] = 'Er is iets misgegaan bij het wijzigen van het recept.'
    render template: 'recipes/edit'
  end

  def destroy
    @recipe = Recipe.destroy(params[:id])
    flash[:notice] = 'Recept verwijderd.'

    redirect_to '/recipes'
  end

  def from_tags
    tags = params[:tags].reject(&:empty?)
    tags.map!(&:to_i)
    render json: {recipe: recipe_from_tags(tags)}, :include => [:result_image]
  end

  private

    def recipe_params
      params.require(:recipe).permit(:name, :description, :additional_info)
    end

end
