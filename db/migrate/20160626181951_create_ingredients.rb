class CreateIngredients < ActiveRecord::Migration
  def change
    create_table :ingredients do |t|
      t.string :name

      t.timestamps null: false
    end

    add_reference :ingredients, :household, index: true
    add_foreign_key :ingredients, :households, on_update: :cascade, on_delete: :nullify
  end
end
