class Recipe < ActiveRecord::Base
  belongs_to :household
  has_many :recipe_tags
  has_many :ingredients
  has_many :tags, through: :recipe_tags

  validates :name, presence: true

  mount_uploader :result_image, RecipeResultUploader
end
