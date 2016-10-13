# encoding: UTF-8
# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# Note that this schema.rb definition is the authoritative source for your
# database schema. If you need to create the application database on another
# system, you should be using db:schema:load, not running all the migrations
# from scratch. The latter is a flawed and unsustainable approach (the more migrations
# you'll amass, the slower it'll run and the greater likelihood for issues).
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema.define(version: 20161013112921) do

  # These are extensions that must be enabled in order to support this database
  enable_extension "plpgsql"

  create_table "groceries", force: :cascade do |t|
    t.integer  "amount"
    t.datetime "created_at",          null: false
    t.datetime "updated_at",          null: false
    t.integer  "household_id"
    t.integer  "ingredient_id"
    t.integer  "measurement_type_id"
  end

  add_index "groceries", ["household_id"], name: "index_groceries_on_household_id", using: :btree
  add_index "groceries", ["ingredient_id"], name: "index_groceries_on_ingredient_id", using: :btree
  add_index "groceries", ["measurement_type_id"], name: "index_groceries_on_measurement_type_id", using: :btree

  create_table "household_invites", force: :cascade do |t|
    t.datetime "created_at",   null: false
    t.datetime "updated_at",   null: false
    t.integer  "household_id"
    t.integer  "user_id"
  end

  add_index "household_invites", ["household_id"], name: "index_household_invites_on_household_id", using: :btree
  add_index "household_invites", ["user_id"], name: "index_household_invites_on_user_id", using: :btree

  create_table "household_users", force: :cascade do |t|
    t.datetime "created_at",   null: false
    t.datetime "updated_at",   null: false
    t.integer  "household_id"
    t.integer  "user_id"
  end

  add_index "household_users", ["household_id", "user_id"], name: "index_household_users_on_household_id_and_user_id", unique: true, using: :btree
  add_index "household_users", ["household_id"], name: "index_household_users_on_household_id", using: :btree
  add_index "household_users", ["user_id"], name: "index_household_users_on_user_id", using: :btree

  create_table "households", force: :cascade do |t|
    t.string   "name",       null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.integer  "owner"
  end

  add_index "households", ["owner"], name: "index_households_on_owner", using: :btree

  create_table "ingredient_proportions", force: :cascade do |t|
    t.datetime "created_at",          null: false
    t.datetime "updated_at",          null: false
    t.integer  "ingredient_id"
    t.integer  "measurement_type_id"
  end

  add_index "ingredient_proportions", ["ingredient_id"], name: "index_ingredient_proportions_on_ingredient_id", using: :btree
  add_index "ingredient_proportions", ["measurement_type_id"], name: "index_ingredient_proportions_on_measurement_type_id", using: :btree

  create_table "ingredients", force: :cascade do |t|
    t.string   "name"
    t.datetime "created_at",   null: false
    t.datetime "updated_at",   null: false
    t.integer  "household_id"
  end

  add_index "ingredients", ["household_id"], name: "index_ingredients_on_household_id", using: :btree

  create_table "measurement_types", force: :cascade do |t|
    t.string   "name"
    t.string   "short_name"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "recipe_ingredients", force: :cascade do |t|
    t.integer  "amount"
    t.datetime "created_at",          null: false
    t.datetime "updated_at",          null: false
    t.integer  "recipe_id"
    t.integer  "ingredient_id"
    t.integer  "measurement_type_id"
  end

  add_index "recipe_ingredients", ["ingredient_id"], name: "index_recipe_ingredients_on_ingredient_id", using: :btree
  add_index "recipe_ingredients", ["measurement_type_id"], name: "index_recipe_ingredients_on_measurement_type_id", using: :btree
  add_index "recipe_ingredients", ["recipe_id", "ingredient_id"], name: "index_recipe_ingredients_on_recipe_id_and_ingredient_id", unique: true, using: :btree
  add_index "recipe_ingredients", ["recipe_id"], name: "index_recipe_ingredients_on_recipe_id", using: :btree

  create_table "recipe_steps", force: :cascade do |t|
    t.integer  "step"
    t.text     "text"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.integer  "recipe_id"
  end

  add_index "recipe_steps", ["recipe_id"], name: "index_recipe_steps_on_recipe_id", using: :btree

  create_table "recipe_tags", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.integer  "recipe_id"
    t.integer  "tag_id"
  end

  add_index "recipe_tags", ["recipe_id"], name: "index_recipe_tags_on_recipe_id", using: :btree
  add_index "recipe_tags", ["tag_id"], name: "index_recipe_tags_on_tag_id", using: :btree

  create_table "recipes", force: :cascade do |t|
    t.string   "name"
    t.text     "description"
    t.string   "result_image"
    t.string   "additional_info"
    t.datetime "created_at",      null: false
    t.datetime "updated_at",      null: false
    t.integer  "household_id"
  end

  add_index "recipes", ["household_id"], name: "index_recipes_on_household_id", using: :btree

  create_table "schedule_meal_tags", force: :cascade do |t|
    t.datetime "created_at",  null: false
    t.datetime "updated_at",  null: false
    t.integer  "schedule_id"
    t.integer  "tag_id"
  end

  add_index "schedule_meal_tags", ["schedule_id"], name: "index_schedule_meal_tags_on_schedule_id", using: :btree
  add_index "schedule_meal_tags", ["tag_id"], name: "index_schedule_meal_tags_on_tag_id", using: :btree

  create_table "schedule_meals", force: :cascade do |t|
    t.string   "name"
    t.integer  "day"
    t.integer  "meal"
    t.datetime "created_at",  null: false
    t.datetime "updated_at",  null: false
    t.integer  "schedule_id"
    t.integer  "recipe_id"
  end

  add_index "schedule_meals", ["recipe_id"], name: "index_schedule_meals_on_recipe_id", using: :btree
  add_index "schedule_meals", ["schedule_id"], name: "index_schedule_meals_on_schedule_id", using: :btree

  create_table "schedules", force: :cascade do |t|
    t.string   "name",         null: false
    t.date     "from"
    t.date     "till"
    t.datetime "created_at",   null: false
    t.datetime "updated_at",   null: false
    t.integer  "household_id"
  end

  add_index "schedules", ["household_id"], name: "index_schedules_on_household_id", using: :btree

  create_table "tags", force: :cascade do |t|
    t.string   "name"
    t.datetime "created_at",   null: false
    t.datetime "updated_at",   null: false
    t.integer  "household_id"
  end

  add_index "tags", ["household_id"], name: "index_tags_on_household_id", using: :btree

  create_table "users", force: :cascade do |t|
    t.string   "email",                  default: "", null: false
    t.string   "encrypted_password",     default: "", null: false
    t.string   "reset_password_token"
    t.datetime "reset_password_sent_at"
    t.datetime "remember_created_at"
    t.integer  "sign_in_count",          default: 0,  null: false
    t.datetime "current_sign_in_at"
    t.datetime "last_sign_in_at"
    t.inet     "current_sign_in_ip"
    t.inet     "last_sign_in_ip"
    t.datetime "created_at",                          null: false
    t.datetime "updated_at",                          null: false
    t.string   "first_name"
    t.string   "family_name",            default: "", null: false
    t.integer  "active_household"
  end

  add_index "users", ["active_household"], name: "index_users_on_active_household", using: :btree
  add_index "users", ["email"], name: "index_users_on_email", unique: true, using: :btree
  add_index "users", ["reset_password_token"], name: "index_users_on_reset_password_token", unique: true, using: :btree

  add_foreign_key "groceries", "households", on_update: :cascade, on_delete: :cascade
  add_foreign_key "groceries", "ingredients", on_update: :cascade, on_delete: :cascade
  add_foreign_key "groceries", "measurement_types", on_update: :cascade, on_delete: :cascade
  add_foreign_key "household_invites", "households", on_update: :cascade, on_delete: :cascade
  add_foreign_key "household_invites", "users", on_update: :cascade, on_delete: :cascade
  add_foreign_key "household_users", "households", on_update: :cascade, on_delete: :cascade
  add_foreign_key "household_users", "users", on_update: :cascade, on_delete: :cascade
  add_foreign_key "households", "users", column: "owner", on_update: :cascade, on_delete: :nullify
  add_foreign_key "ingredient_proportions", "ingredients", on_update: :cascade, on_delete: :cascade
  add_foreign_key "ingredient_proportions", "measurement_types", on_update: :cascade, on_delete: :cascade
  add_foreign_key "ingredients", "households", on_update: :cascade, on_delete: :nullify
  add_foreign_key "recipe_ingredients", "ingredients", on_update: :cascade, on_delete: :cascade
  add_foreign_key "recipe_ingredients", "measurement_types", on_update: :nullify, on_delete: :nullify
  add_foreign_key "recipe_ingredients", "recipes", on_update: :cascade, on_delete: :cascade
  add_foreign_key "recipe_steps", "recipes", on_update: :cascade, on_delete: :cascade
  add_foreign_key "recipe_tags", "recipes", on_update: :cascade, on_delete: :cascade
  add_foreign_key "recipe_tags", "tags", on_update: :cascade, on_delete: :cascade
  add_foreign_key "recipes", "households", on_update: :cascade, on_delete: :cascade
  add_foreign_key "schedule_meal_tags", "schedules", on_update: :cascade, on_delete: :cascade
  add_foreign_key "schedule_meal_tags", "tags", on_update: :cascade, on_delete: :cascade
  add_foreign_key "schedule_meals", "recipes", on_update: :cascade, on_delete: :cascade
  add_foreign_key "schedule_meals", "schedules", on_update: :cascade, on_delete: :cascade
  add_foreign_key "schedules", "households", on_update: :cascade, on_delete: :cascade
  add_foreign_key "tags", "households", on_update: :cascade, on_delete: :cascade
  add_foreign_key "users", "households", column: "active_household", on_update: :cascade, on_delete: :nullify
end
