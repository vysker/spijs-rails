class CreateMeasurementTypes < ActiveRecord::Migration
  def change
    create_table :measurement_types do |t|
      t.string :name
      t.string :short_name

      t.timestamps null: false
    end
  end
end
