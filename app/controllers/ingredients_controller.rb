class IngredientsController < ApplicationController

  before_action :require_active_household

  def index
    @ingredients = Ingredient.all
    render template: 'ingredients/index'
  end

  def new
    @ingredient = Ingredient.new
    render template: 'ingredients/new'
  end

  def create
    ingredient = Ingredient.new(ingredient_params)

    if ingredient.save
      flash[:notice] = "#{ingredient.name} is toegevoegd aan de lijst met ingredienten."
    else
      flash[:error] = "Er is iets mis gegaan bij het aanmaken van het ingredient."
    end

    redirect_to '/ingredients/new'
  end

  def edit
    @ingredient = Ingredient.find(params[:id])

    unless @ingredient
      flash[:error] = 'Dit ingredient bestaat niet.'
      redirect_to '/ingredients' and return
    end

    render template: 'ingredients/edit'
  end

  def update
    ingredient = Ingredient.find(params[:id])

    if ingredient && ingredient.update_attributes(ingredient_params)
      flash[:notice] = "#{ingredient.name} is bijgewerkt."
    else
      flash[:error] = "Er is iets mis gegaan bij het wijzigen van het ingredient."
    end

    redirect_to '/ingredients'
  end
  
  def destroy
    Ingredient.destroy(params[:id])
    flash[:notice] = 'Ingredient is verwijderd.'
    redirect_to '/ingredients'
  end

  private

    def ingredient_params
      params.require(:ingredient).permit(:name)
    end

end
