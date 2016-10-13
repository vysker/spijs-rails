class HouseholdInvite < ActiveRecord::Base
  belongs_to :household
  belongs_to :user
end
