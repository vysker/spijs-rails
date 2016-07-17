class Recipe < ActiveRecord::Base
  belongs_to :household
  has_many :ingredients
end
