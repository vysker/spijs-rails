class RecipeIngredient < ActiveRecord::Base
  belongs_to :recipe
  belongs_to :ingredient
  belongs_to :measurement_type

  validates :ingredient, :recipe, presence: true
end
