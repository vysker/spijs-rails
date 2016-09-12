class AddUserProperties < ActiveRecord::Migration
  def change
    # Add first_name and family_name column
    add_column :users, :first_name, :string
    add_column :users, :family_name, :string, null: false, default: ''

    # Add column that represents the currently active household for the user
    add_reference :users, :household, index: true
    add_foreign_key :users, :households, on_update: :cascade, on_delete: :nullify

    rename_column :users, :household_id, :active_household
  end
end
