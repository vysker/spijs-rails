class CreateHouseholdInvites < ActiveRecord::Migration
  def change
    create_table :household_invites do |t|
      t.timestamps null: false
    end

    add_reference :household_invites, :household, index: true
    add_foreign_key :household_invites, :households, on_update: :cascade, on_delete: :cascade

    add_reference :household_invites, :user, index: true
    add_foreign_key :household_invites, :users, on_update: :cascade, on_delete: :cascade
  end
end
