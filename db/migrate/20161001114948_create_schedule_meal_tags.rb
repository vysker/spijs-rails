class CreateScheduleMealTags < ActiveRecord::Migration
  def change
    create_table :schedule_meal_tags do |t|

      t.timestamps null: false
    end

    add_reference :schedule_meal_tags, :schedule, index: true
    add_foreign_key :schedule_meal_tags, :schedules, on_update: :cascade, on_delete: :cascade

    add_reference :schedule_meal_tags, :tag, index: true
    add_foreign_key :schedule_meal_tags, :tags, on_update: :cascade, on_delete: :cascade
  end
end
