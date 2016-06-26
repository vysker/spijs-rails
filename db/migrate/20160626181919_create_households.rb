class CreateHouseholds < ActiveRecord::Migration
  def change
    create_table :households do |t|
      t.string :name, null: false

      t.timestamps null: false
    end

    # Owner of the household
    add_reference :households, :user, index: true
    add_foreign_key :households, :users, on_update: :cascade, on_delete: :nullify

    rename_column :households, :user_id, :owner
  end
end
