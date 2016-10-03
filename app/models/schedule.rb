class Schedule < ActiveRecord::Base
  has_many :schedule_meals

  before_create :set_default_from_value, :set_default_till_value

  def set_default_from_value
    self.from = Time.now if self.from.blank?
  end

  def set_default_till_value
    self.till = self.from + 7.days if self.till.blank?
  end

end
