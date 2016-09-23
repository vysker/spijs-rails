class CreateRecipeSteps < ActiveRecord::Migration
  def change
    create_table :recipe_steps do |t|
      t.integer :step
      t.text :text

      t.timestamps null: false
    end

    add_reference :recipe_steps, :recipe, index: true
    add_foreign_key :recipe_steps, :recipes, on_update: :cascade, on_delete: :cascade
  end
end
