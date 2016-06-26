class CreateIngredientProportions < ActiveRecord::Migration
  def change
    create_table :ingredient_proportions do |t|
      t.timestamps null: false
    end

    add_reference :ingredient_proportions, :ingredient, index: true
    add_foreign_key :ingredient_proportions, :ingredients, on_update: :cascade, on_delete: :cascade

    add_reference :ingredient_proportions, :measurement_type, index: true
    add_foreign_key :ingredient_proportions, :measurement_types, on_update: :cascade, on_delete: :cascade
  end
end
