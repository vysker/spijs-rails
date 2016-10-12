class ApplicationController < ActionController::Base
  # Prevent CSRF attacks by raising an exception.
  # For APIs, you may want to use :null_session instead.
  protect_from_forgery with: :exception

  before_action :authenticate_user!

  protected

    def current_household
      if has_active_household?
        return current_user.active_household
      end

      return nil
    end

    def in_household household_id
      household_user = HouseholdUser.where(user_id: current_user.id, household_id: household_id)

      if household_user
        return true
      end

      return false
    end

    def my_households
      households = Household.joins(:household_users)
        .includes(:household_users)
        .where('household_users.user_id': current_user.id)
        
      return households
    end

    def is_household_owner? household_id
      household = Household.find(household_id)

      if household && household.owner == current_user.id
        return true
      end

      return false
    end

    def has_active_household?
      if current_user.active_household != nil
        return true
      end

      return false
    end

    def require_active_household
      unless has_active_household?
        flash[:error] = 'Er is geen huishouden gekozen. U kunt pas aan de slag wanneer u deelneemt aan een huishouden en deze op <b>actief</b> zet.'
        redirect_to '/' # TODO: Redirect to 'households'
      end

      @household = Household.find(current_user.active_household)
    end

    def recipe_from_tags tags
      return matching_recipes(tags).sample
    end

    def matching_recipes tags
      @recipes = Recipe.where(household_id: current_user.active_household)
          
      matches = @recipes.select do |r|
        recipe_tags_ids = r.tags.map(&:id)
        tags.any? do |t|
          recipe_tags_ids.include?(t)
        end
      end

      return matches
    end

end
