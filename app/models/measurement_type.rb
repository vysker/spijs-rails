class MeasurementType < ActiveRecord::Base
  has_many :recipe_ingredient
end
