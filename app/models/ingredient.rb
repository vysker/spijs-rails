class Ingredient < ActiveRecord::Base
  belongs_to :household
  belongs_to :measurement_type
end
