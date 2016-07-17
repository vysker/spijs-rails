class IngredientsController < ApplicationController

  def index
    @ingredients = Ingredient.all
    render template: 'ingredients/index'
  end

end
