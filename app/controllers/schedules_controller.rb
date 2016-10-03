class SchedulesController < ApplicationController

  before_action :require_active_household

  def index
    @schedules = Schedule.where(household_id: current_user.active_household)
    render template: 'schedules/index'
  end

  def show
    @schedule = Schedule.includes(:schedule_meals).find(params[:id])
    @days = {}

    if @schedule && in_household(@schedule.household_id)
      @schedule.schedule_meals.sort_by{ |sm| [sm.day, sm.meal] }.each do |meal|
        @days[meal.day] = [] unless @days[meal.day]
        @days[meal.day].push(*meal)
      end
    else
      flash[:error] = 'Je hebt geen toestemming om deze planning te bekijken.'
      redirect_to '/schedules' and return
    end

    render template: 'schedules/show'
  end

  def new
    @schedule = Schedule.new
    @schedule.name = current_user.first_name << ' ' << Time.now.strftime("%Y-%m-%d")
    @schedule.from = Time.now
    @schedule.till = Time.now + 7.days

    render template: 'schedules/new'
  end

  def preview
    @schedule = Schedule.new(schedule_params)
    @recipes = Recipe.where(household_id: current_user.active_household)

    @meals = params[:meals]
    @days = []
    unless @meals.empty?
      num_days = (@schedule.till - @schedule.from).to_i

      num_days.times do
        matching_recipes = []
        @meals.reject!{ |m| m['tags'].reject(&:empty?).empty? }

        @meals.each do |m|
          tags = m['tags'].map{ |t| t.to_i }
          
          recipes = @recipes.select do |r|
            recipe_tags_ids = r.tags.map(&:id)
            tags.any? do |t|
              recipe_tags_ids.include?(t)
            end
          end

          chosen_recipe = recipes.first
          matching_recipes.push(chosen_recipe)
        end

        @days.push(matching_recipes)
      end
    end

    render template: 'schedules/preview'
  end

  def create
    days = params[:days]

    Schedule.transaction do
      @schedule = Schedule.new(schedule_params.merge(:household_id => current_user.active_household))

      if @schedule.save
        schedule_meal_inserts = []
        # NOTE: days.values is used here because of the specific html form structure. When creating an API version of this action, do not use .values
        days.values.each_with_index do |day, day_index|
          # NOTE: see note above.
          day.values.reject{ |meal| meal['recipe_id'].blank? }.each_with_index do |meal, meal_index|
            schedule_meal_inserts.push({name: meal['name'], day: day_index + 1, meal: meal_index + 1, recipe_id: meal['recipe_id'], schedule_id: @schedule.id})
          end
        end

        ScheduleMeal.create(schedule_meal_inserts)
      end
    end

    redirect_to '/schedules'
  end

  def destroy
    @schedule = Schedule.find(params[:id])

    if @schedule && in_household(@schedule.household_id)
      @schedule.destroy
      flash[:notice] = "Planning '#{@schedule.name}' is verwijderd."
    else
      flash[:error] = 'Er is iets mis gegaan bij het verwijderen van de planning.'
    end

    redirect_to '/schedules'
  end

  private

    def schedule_params
      params.require(:schedule).permit(:name, :from, :till)
    end

end
