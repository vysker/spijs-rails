class TagsController < ApplicationController

  before_action :require_active_household

  def index
    @tags = Tag.where(household_id: current_user.active_household)
    render template: 'tags/index'
  end

  def show
    @tag = Tag.find(params[:id])
    unless @tag && am_in_household?(@tag.household_id)
      flash[:error] = 'U maakt geen deel uit van dit huishouden.'
      redirect_to '/tags'
    end

    render template: "tags/show"
  end

  def new
    @tag = Tag.new
    render template: 'tags/new'
  end

  def create
    @tag = Tag.new(tag_params.merge(:household_id => current_user.active_household))

    unless @tag.save
      flash[:error] = "Er is iets misgegaan bij het aanmaken van de tag"
      redirect_to '/tags' and return
    end

    flash[:notice] = "De tag #{@tag.name} is aangemaakt."
    redirect_to '/tags'
  end

  def edit
    unless am_in_household?(params[:id])
      flash[:error] = 'U maakt geen deel uit van dit huishouden.'      
    end

    @tag = Tag.find(params[:id])
    render template: 'tags/edit'
  end

  def update
    @tag = Tag.find(params[:id])
    if @tag && am_in_household?(@tag.household_id)
      @tag.update_attributes(tag_params)
      
      flash[:notice] = 'Tag bijgewerkt.'
      redirect_to '/tags' and return
    end

    flash[:error] = 'Er is iets misgegaan bij het wijzigen van de tag.'
    render template: 'tags/edit'
  end

  def destroy
    @tag = Tag.destroy(params[:id])
    flash[:notice] = 'Tag verwijderd.'

    redirect_to '/tags'
  end

  private

    def tag_params
      params.require(:tag).permit(:name)
    end

end
