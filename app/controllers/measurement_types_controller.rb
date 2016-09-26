class MeasurementTypesController < ApplicationController

  before_action :require_active_household

  def index
    @measurement_types = MeasurementType.all
    render template: 'measurement_types/index'
  end

  def new
    @measurement_type = MeasurementType.new
    render template: 'measurement_types/new'
  end

  def create
    measurement_type = MeasurementType.new(measurement_type_params)

    if measurement_type.save
      flash[:notice] = "#{measurement_type.name} is toegevoegd aan de lijst met meeteenheden."
    else
      flash[:error] = 'Er is iets mis gegaan bij het aanmaken van de meeteenheid.'
    end

    redirect_to '/measurement_types/new'
  end

  def edit
    @measurement_type = MeasurementType.find(params[:id])

    unless @measurement_type
      flash[:error] = 'Deze meeteenheid bestaat niet.'
      redirect_to '/measurement_types' and return
    end

    render template: 'measurement_types/edit'
  end

  def update
    measurement_type = MeasurementType.find(params[:id])

    if measurement_type && measurement_type.update_attributes(measurement_type_params)
      flash[:notice] = "#{measurement_type.name} is bijgewerkt."
    else
      flash[:error] = 'Er is iets mis gegaan bij het wijzigen van de meeteenheid.'
    end

    redirect_to '/measurement_types'
  end
  
  def destroy
    MeasurementType.destroy(params[:id])
    flash[:notice] = 'Meeteenheid is verwijderd.'
    redirect_to '/measurement_types'
  end

  private

    def measurement_type_params
      params.require(:measurement_type).permit(:name)
    end

end
