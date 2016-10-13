class Household < ActiveRecord::Base
  has_many :users
  has_many :household_users
  has_many :household_invites
  has_many :ingredients
  has_many :recipes
end
