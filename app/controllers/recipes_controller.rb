class RecipesController < ApplicationController

  before_action :require_active_household

  def index
    @recipes = Recipe.where(household_id: current_user.active_household)
    render template: 'recipes/index'
  end

  def new
    @recipe = Recipe.new
    render template: 'recipes/new'
  end

  def create
    Recipe.transaction do
      @recipe = Recipe.new(params[:recipe])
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

  private

    def recipe_params
      params.require(:recipe).permit(:name, :description, :result_image, :instructions_image, :external_reference)
    end

end
