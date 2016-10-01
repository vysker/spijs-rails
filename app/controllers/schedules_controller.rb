class SchedulesController < ApplicationController

  before_action :require_active_household

  def index
    @schedules = Schedule.where(household_id: current_user.active_household)
    render template: 'schedules/index'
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
        @meals.each do |m|
          next if m['index'] == '-1'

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
  end

  private

    def schedule_params
      params.require(:schedule).permit(:name, :from, :till)
    end

end
