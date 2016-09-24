class CreateRecipeTags < ActiveRecord::Migration
  def change
    create_table :recipe_tags do |t|
      t.timestamps null: false
    end

    add_reference :recipe_tags, :recipe, index: true
    add_foreign_key :recipe_tags, :recipes, on_update: :cascade, on_delete: :cascade

    add_reference :recipe_tags, :tag, index: true
    add_foreign_key :recipe_tags, :tags, on_update: :cascade, on_delete: :cascade
  end
end
