class CreateRecipes < ActiveRecord::Migration
  def change
    create_table :recipes do |t|
      t.string :name
      t.text :description
      t.string :result_image
      t.string :instructions_image
      t.string :external_reference

      t.timestamps null: false
    end

    add_reference :recipes, :household, index: true
    add_foreign_key :recipes, :households, on_update: :cascade, on_delete: :cascade
  end
end
