# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[8.1].define(version: 2026_06_24_080600) do
  create_table "addresses", force: :cascade do |t|
    t.integer "addressable_id", null: false
    t.string "addressable_type", null: false
    t.string "city"
    t.string "country"
    t.datetime "created_at", null: false
    t.decimal "latitude", precision: 10, scale: 6
    t.decimal "longitude", precision: 10, scale: 6
    t.string "postal_code"
    t.string "state"
    t.string "street_1"
    t.string "street_2"
    t.datetime "updated_at", null: false
    t.index ["addressable_type", "addressable_id"], name: "index_addresses_on_addressable"
  end

  create_table "chat_bubbles", force: :cascade do |t|
    t.text "body"
    t.text "caption"
    t.integer "chat_id", null: false
    t.datetime "created_at", null: false
    t.integer "duration"
    t.string "file_url"
    t.string "type", null: false
    t.datetime "updated_at", null: false
    t.index ["chat_id"], name: "index_chat_bubbles_on_chat_id"
  end

  create_table "chats", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.integer "task_id", null: false
    t.datetime "updated_at", null: false
    t.index ["task_id"], name: "index_chats_on_task_id"
  end

  create_table "divisions", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.boolean "default"
    t.integer "farm_id", null: false
    t.string "name"
    t.datetime "updated_at", null: false
    t.index ["farm_id"], name: "index_divisions_on_farm_id"
  end

  create_table "farms", force: :cascade do |t|
    t.text "about"
    t.datetime "created_at", null: false
    t.string "name"
    t.integer "owner_id", null: false
    t.string "profile_photo_url"
    t.datetime "updated_at", null: false
    t.index ["owner_id"], name: "index_farms_on_owner_id"
  end

  create_table "owners", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.date "date_of_birth"
    t.string "email", default: "", null: false
    t.string "encrypted_password", default: "", null: false
    t.string "firstname"
    t.string "lastname"
    t.string "middlename"
    t.string "mobile_number", default: "", null: false
    t.string "profile_photo_url"
    t.datetime "remember_created_at"
    t.datetime "reset_password_sent_at"
    t.string "reset_password_token"
    t.datetime "updated_at", null: false
    t.index ["email"], name: "index_owners_on_email", unique: true
    t.index ["mobile_number"], name: "index_owners_on_mobile_number", unique: true
    t.index ["reset_password_token"], name: "index_owners_on_reset_password_token", unique: true
  end

  create_table "sub_divisions", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.boolean "default"
    t.integer "division_id", null: false
    t.string "name"
    t.integer "quantity"
    t.datetime "updated_at", null: false
    t.index ["division_id"], name: "index_sub_divisions_on_division_id"
  end

  create_table "tags", force: :cascade do |t|
    t.string "color"
    t.datetime "created_at", null: false
    t.string "name"
    t.integer "task_id", null: false
    t.datetime "updated_at", null: false
    t.index ["task_id"], name: "index_tags_on_task_id"
  end

  create_table "tasks", force: :cascade do |t|
    t.boolean "completed"
    t.datetime "completed_at"
    t.datetime "created_at", null: false
    t.text "detail"
    t.integer "sub_division_id", null: false
    t.datetime "updated_at", null: false
    t.integer "worker_id", null: false
    t.index ["sub_division_id"], name: "index_tasks_on_sub_division_id"
    t.index ["worker_id"], name: "index_tasks_on_worker_id"
  end

  create_table "workers", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "email", default: "", null: false
    t.string "encrypted_password", default: "", null: false
    t.string "firstname"
    t.string "lastname"
    t.string "middlename"
    t.string "mobile_number", default: "", null: false
    t.integer "owner_id", null: false
    t.datetime "remember_created_at"
    t.datetime "reset_password_sent_at"
    t.string "reset_password_token"
    t.datetime "updated_at", null: false
    t.index ["email"], name: "index_workers_on_email", unique: true
    t.index ["mobile_number"], name: "index_workers_on_mobile_number", unique: true
    t.index ["owner_id"], name: "index_workers_on_owner_id"
    t.index ["reset_password_token"], name: "index_workers_on_reset_password_token", unique: true
  end

  add_foreign_key "chat_bubbles", "chats"
  add_foreign_key "chats", "tasks"
  add_foreign_key "divisions", "farms"
  add_foreign_key "farms", "owners"
  add_foreign_key "sub_divisions", "divisions"
  add_foreign_key "tags", "tasks"
  add_foreign_key "tasks", "sub_divisions"
  add_foreign_key "tasks", "workers"
  add_foreign_key "workers", "owners"
end
