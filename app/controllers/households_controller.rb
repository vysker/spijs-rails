class HouseholdsController < ApplicationController

  def index
    @households = my_households
    
    @active_household_id = -1
    if has_active_household?
      @active_household_id = current_user.active_household
    end

    render template: 'households/index'
  end

  def show
    unless am_in_household?(params[:id])
      flash[:error] = 'Je bent geen lid van dit huishouden.'
      redirect_to '/households' and return
    end

    @household = Household.includes(:household_users).find(params[:id])
    if @household
      @am_owner = am_household_owner?(@household.id)
      render template: 'households/show' and return
    end

    flash[:error] = 'Dit huishouden bestaat niet.'
    redirect_to '/household'
  end

  def new
    @household = Household.new
    render template: 'households/new'
  end

  def create
    Household.transaction do
      @household = Household.new(params.require(:household).permit(:name, :owner).merge(:owner => current_user.id))
      if @household.save
        household_user = HouseholdUser.new(user_id: current_user.id, household_id: @household.id)
        if household_user.save
          flash[:notice] = "Huishouden \"#{@household.name}\" is aangemaakt."
        else
          flash[:error] = "Er is iets mis gegaan bij het aanmaken van het huishouden. Gebruiker kon niet gekoppeld worden aan huishouden."
          raise ActiveRecord::Rollback, 'Er is iets mis gegaan bij het aanmaken van het huishouden.'
        end
      else
        flash[:error] = "Er is iets mis gegaan bij het aanmaken van het huishouden."
        raise ActiveRecord::Rollback, 'Er is iets mis gegaan bij het aanmaken van het huishouden. Huishouden kon niet worden opgeslagen.'
      end
    end

    redirect_to '/households'
  end

  def join
    # If (on_invite_list and i_am_the_invitee) or is_public_household
    # Then add to household_users
    # Else
    # Do nothing 
  end

  def leave
    if am_in_household?(params[:id])
      household_user = HouseholdUser.where(user_id: current_user.id, id: params[:id])

      if household_user
        household_rest = HouseholdUser.where(id: params[:id])
        if household_rest.blank?
          @household = Household.find(params[:id])
          return render template: 'households/leave_and_destroy'
        end

        household_user.destroy_all
        flash[:notice] = 'U heeft het huishouden verlaten.'
      end
    else
      flash[:error] = 'U maakt geen deel uit van dit huishouden.'
    end

    return redirect_to '/households'
  end

  def leave_and_destroy
    if am_household_owner?(params[:id])
      Household.destroy(params[:id])
      # Are the household_users properly cascaded?      
      flash[:notice] = 'U heeft het huishouden verlaten en verwijderd.'
    else
      flash[:error] = 'U bent niet de eigenaar van dit huishouden.'
    end

    redirect_to '/households'
  end

  def set_active
    if am_in_household?(params[:id])
      current_user.active_household = params[:id]
      current_user.save

      flash[:notice] = 'Huishouden is op actief gezet.'
    end

    redirect_to '/households'
  end

end
