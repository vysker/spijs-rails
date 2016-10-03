class CreateSchedules < ActiveRecord::Migration
  def change
    create_table :schedules do |t|
      t.string :name, null: false
      t.date :from # Default is set in model, otherwise Time.now would be hardcoded on migration (i.e. if migration is run at 2016-10-01, the default value will always be 2016-10-01)
      t.date :till

      t.timestamps null: false
    end

    add_reference :schedules, :household, index: true
    add_foreign_key :schedules, :households, on_update: :cascade, on_delete: :cascade
  end
end
