class RecipesController < ApplicationController

  before_action :require_active_household

  def index
    @recipes = Recipe.where(household_id: current_user.active_household)
    render template: 'recipes/index'
  end

  def show
    @recipe = Recipe.find(params[:id])
    unless @recipe && in_household(@recipe.household_id)
      flash[:error] = 'U maakt geen deel uit van dit huishouden.'
      redirect_to '/recipes'
    end

    @ingredients = RecipeIngredient.where(recipe_id: @recipe.id)
    render template: 'recipes/show'
  end

  def new
    @recipe = Recipe.new
    render template: 'recipes/new'
  end

  def create
    Recipe.transaction do
      @recipe = Recipe.new(recipe_params)
      @recipe.household_id = current_user.active_household

      if @recipe.save
        ingredients = params[:ingredient]

        ingredients.each do |ingredient|
          RecipeIngredient.create(recipe_id: @recipe.id, ingredient_id: ingredient)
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
    render template: 'recipes/edit'
  end

  def update
    @recipe = Recipe.find(params[:id])
    if @recipe && in_household(@recipe.household_id)
      Recipe.transaction do
        @recipe.update_attributes(recipe_params)

        old_ingredients = RecipeIngredient.where(recipe_id: @recipe.id).map(&:ingredient_id) # Get ingredient_ids only
        new_ingredients = params[:ingredients]

        # Left join ingredients, i.e. get ingredients that are no longer in the recipe
        obsolete_ingredients = old_ingredients - new_ingredients
        # Right join ingredients, i.e. get ingredients that are new to the recipe
        added_ingredients = new_ingredients - old_ingredients

        @obsolete_ingredients = RecipeIngredient.where(recipe_id: @recipe.id, ingredient_id: obsolete_ingredients)
        @obsolete_ingredients.destroy_all

        added_ingredients_insert = []
        added_ingredients.each { |i| added_ingredients_insert.push({recipe_id: @recipe.id, ingredient_id: i}) }
        RecipeIngredient.create(added_ingredients_insert)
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

  private

    def recipe_params
      params.require(:recipe).permit(:name, :description, :result_image, :instructions_image, :external_reference)
    end

end
