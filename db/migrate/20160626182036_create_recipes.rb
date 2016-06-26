class CreateRecipes < ActiveRecord::Migration
  def change
    create_table :recipes do |t|
      t.string :name
      t.text :description
      t.string :result_image
      t.string :instructions_image

      t.timestamps null: false
    end
  end
end
