class CreateScheduleMeals < ActiveRecord::Migration
  def change
    create_table :schedule_meals do |t|
      t.string :name
      t.integer :day
      t.integer :meal

      t.timestamps null: false
    end

    add_reference :schedule_meals, :schedule, index: true
    add_foreign_key :schedule_meals, :schedules, on_update: :cascade, on_delete: :nullify

    add_reference :schedule_meals, :recipe, index: true
    add_foreign_key :schedule_meals, :recipes, on_update: :cascade, on_delete: :nullify
  end
end
