class CreateIngredients < ActiveRecord::Migration
  def change
    create_table :ingredients do |t|
      t.string :name

      t.timestamps null: false
    end

    add_reference :ingredients, :household, index: true
    add_foreign_key :ingredients, :households, on_update: :cascade, on_delete: :nullify

    # Primary measurement type of the ingredient
    add_reference :ingredients, :measurement_type, index: true
    add_foreign_key :ingredients, :measurement_types, on_update: :cascade, on_delete: :nullify
  end
end
