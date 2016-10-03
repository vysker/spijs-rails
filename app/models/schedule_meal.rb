class ScheduleMeal < ActiveRecord::Base
  belongs_to :schedule
  belongs_to :recipe
end
