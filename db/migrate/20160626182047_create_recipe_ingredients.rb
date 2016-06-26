class CreateRecipeIngredients < ActiveRecord::Migration
  def change
    create_table :recipe_ingredients do |t|
      t.integer :amount

      t.timestamps null: false
    end

    add_reference :recipe_ingredients, :recipe, index: true
    add_foreign_key :recipe_ingredients, :recipes, on_update: :cascade, on_delete: :cascade

    add_reference :recipe_ingredients, :ingredient, index: true
    add_foreign_key :recipe_ingredients, :ingredients, on_update: :cascade, on_delete: :cascade

    add_index :recipe_ingredients, [:recipe_id, :ingredient_id], unique: true

    add_reference :recipe_ingredients, :measurement_type, index: true
    add_foreign_key :recipe_ingredients, :measurement_types, on_update: :nullify, on_delete: :nullify
  end
end
