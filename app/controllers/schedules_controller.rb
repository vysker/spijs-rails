class SchedulesController < ApplicationController

  before_action :require_active_household

  def index
    @schedules = Schedule.where(household_id: current_user.active_household)
    render template: 'schedules/index'
  end

  def show
    @schedule = Schedule.includes(:schedule_meals).find(params[:id])
    @days = {}

    if @schedule && am_in_household?(@schedule.household_id)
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
    @schedule.from = Time.now + 1.days
    @schedule.till = Time.now + 8.days

    render template: 'schedules/new'
  end

  def preview
    @schedule = Schedule.new(schedule_params)

    @meals = params[:meals]
    @days = []
    unless @meals.empty?
      num_days = (@schedule.till - @schedule.from).to_i

      num_days.times do
        matching_recipes = []
        @meals.reject!{ |m| m['tags'].reject(&:empty?).empty? }

        @meals.each do |m|
          tags = m['tags'].map{ |t| t.to_i }

          chosen_recipe = recipe_from_tags(tags)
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
        # NOTE: days.values is used here because of the specific html form structure. When creating an API version of this action, do not use .values. Or maybe do? At least consider it.
        days.each do |day_index, day|
          # NOTE: see note above.
          day.reject{ |meal_index, meal| meal['recipe_id'].blank? }.each do |meal_index, meal|
            schedule_meal_inserts.push({name: meal['name'], day: day_index, meal: meal_index, recipe_id: meal['recipe_id'], schedule_id: @schedule.id})
          end
        end

        ScheduleMeal.create(schedule_meal_inserts)
      end
    end

    redirect_to '/schedules'
  end

  def edit
    @schedule = Schedule.includes(:schedule_meals).find(params[:id])
    @days = {}

    if @schedule && am_in_household?(@schedule.household_id)
      # Sort the schedule meals by day, then meal. So the array will be sorted like:
      # day 1 meal 1, day 1 meal 2, day 2 meal 1, day meal 2, etc.
      @schedule.schedule_meals.sort_by{ |sm| [sm.day, sm.meal] }.each do |meal|
        @days[meal.day] = [] unless @days[meal.day]
        @days[meal.day].push(*meal)
      end
    else
      flash[:error] = 'Je hebt geen toestemming om deze planning te wijzigen.'
      redirect_to '/schedules' and return
    end

    render template: 'schedules/edit'
  end

  def update
    @schedule = Schedule.includes(:schedule_meals).find(params[:id])

    unless @schedule && am_in_household?(@schedule.household_id)
      flash[:error] = 'Je hebt geen toestemming om deze planning te wijzigen.'      
      redirect_to '/schedules' and return
    end

    new_days = params[:days]
    new_days.each do |day|
      day.reject!{ |meal| meal['recipe_id'].blank? }
    end
    new_days.keys.each do |key|
      new_days[(key.to_i rescue key) || key] = new_days.delete(key)
    end
    new_days.each do |day_index, day|
      day.keys.each do |key|
        new_days[day_index][(key.to_i rescue key) || key] = new_days[day_index].delete(key)    
      end
    end
    # abort new_days.inspect

    Schedule.transaction do
      old_days = []
      @schedule.schedule_meals.sort_by{ |sm| [sm.day, sm.meal] }.each do |meal|
        if new_days[meal.day] && new_days[meal.day][meal.meal]
          old_days[meal.day] = [] unless old_days[meal.day]
          old_days[meal.day].push(*meal)
        else
          meal.destroy
        end
      end

      new_days.each do |day_index, day|
        meal_diff = day.size - old_days[day_index].size

        if meal_diff > 0
          condition = day.size - meal_diff - 1
          day.select{ |meal_index, meal| meal_index > condition }.each do |meal_index, meal|
            ScheduleMeal.create({
              day: day_index,
              meal: meal_index,
              recipe_id: meal['recipe_id'],
              name: meal['name'],
              schedule_id: @schedule.id
            })
          end
        end

        old_meals = @schedule.schedule_meals.select{ |m| m.day == day_index }
        day.each do |meal_index, meal|
          old_meal = old_meals.select{ |m| m.meal == meal_index }.first
          if old_meal
            old_meal.name = meal['name']
            old_meal.recipe_id = meal['recipe_id']
            old_meal.save
          end
        end
      end

      @schedule.update_attributes(schedule_params)
    end

    flash[:notice] = 'De planning is gewijzigd.'
    redirect_to "/schedules/#{@schedule.id}"
  end

  def destroy
    @schedule = Schedule.find(params[:id])

    if @schedule && am_in_household?(@schedule.household_id)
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
