class CreateHouseholdUsers < ActiveRecord::Migration
  def change
    create_table :household_users do |t|
      t.timestamps null: false
    end

    add_reference :household_users, :household, index: true
    add_foreign_key :household_users, :households, on_update: :cascade, on_delete: :cascade

    add_reference :household_users, :user, index: true
    add_foreign_key :household_users, :users, on_update: :cascade, on_delete: :cascade

    add_index :household_users, [:household_id, :user_id], unique: true
  end
end
