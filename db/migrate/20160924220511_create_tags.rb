class CreateTags < ActiveRecord::Migration
  def change
    create_table :tags do |t|
      t.string :name

      t.timestamps null: false
    end

    add_reference :tags, :household, index: true
    add_foreign_key :tags, :households, on_update: :cascade, on_delete: :cascade
  end
end
