class CreateGroceries < ActiveRecord::Migration
  def change
    create_table :groceries do |t|
      t.integer :amount

      t.timestamps null: false
    end

    add_reference :groceries, :household, index: true
    add_foreign_key :groceries, :households, on_update: :cascade, on_delete: :cascade

    add_reference :groceries, :ingredient, index: true
    add_foreign_key :groceries, :ingredients, on_update: :cascade, on_delete: :cascade

    add_reference :groceries, :measurement_type, index: true
    add_foreign_key :groceries, :measurement_types, on_update: :cascade, on_delete: :cascade
  end
end
