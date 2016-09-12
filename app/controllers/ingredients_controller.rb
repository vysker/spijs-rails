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
    @ingredient = Ingredient.new(params[:ingredient].merge(:household_id => current_user.active_household))

    if @ingredient.save
      flash[:notice] = "#{@ingredient.name} is toegevoegd aan de lijst met ingredienten."
    else
      flash[:error] = "Er is iets mis gegaan bij het aanmaken van het ingredient."
    end

    redirect_to '/ingredients/new'
  end

  private

    def ingredient_params
      params.require(:ingredient).permit(:name, :measurement_type_id, :household_id)
    end

end
