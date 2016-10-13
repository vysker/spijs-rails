class HouseholdUsersController < ApplicationController

  def index
    render template: 'household_users/index'
  end

  def new
    @household = Household.includes(:household_invites).find(params[:household_id])
    render template: 'household_users/new'
  end

  def invite
    invitee = nil
    invitee = User.where(params[:email]).first if params[:email].present?
    invitee = User.find(params[:user_id]) if params[:user_id].present?

    if invitee
      if user_in_household?(invitee.id, params[:household_id])
        flash[:error] = 'Deze gebruiker bestaat al in het huishouden.'
      else
        household_invite = HouseholdInvite.first_or_create(user_id: invitee.id, household_id: params[:household_id])
        flash[:notice] = 'De gebruiker heeft een uitnodiging ontvangen.' if household_invite
      end
    else
      flash[:error] = 'Deze gebruiker bestaat niet.'
    end

    redirect_back
  end

  def kick
    if am_household_owner?(params[:household_id])
      household_user = HouseholdUser.where(user_id: params[:id]) # .first?
      household_user.destroy if household_user
    else
      flash[:error] = 'Je bent niet bevoegd om een persoon uit het huishouden te verwijderen.'
      redirect_back
    end
  end

end
