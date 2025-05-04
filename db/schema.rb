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

ActiveRecord::Schema[8.0].define(version: 2025_05_01_143224) do
  create_table "guests", force: :cascade do |t|
    t.string "name"
    t.string "email"
    t.integer "status"
    t.integer "invite_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["invite_id"], name: "index_guests_on_invite_id"
  end

  create_table "hosts", force: :cascade do |t|
    t.string "name"
    t.string "email"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "invites", force: :cascade do |t|
    t.string "title"
    t.text "details"
    t.datetime "start_date"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "token"
    t.string "location_name"
    t.datetime "end_date"
    t.string "location_address"
    t.string "theme"
    t.integer "host_id", null: false
    t.integer "status", default: 0, null: false
    t.index ["host_id"], name: "index_invites_on_host_id"
    t.index ["token"], name: "index_invites_on_token", unique: true
  end

  add_foreign_key "guests", "invites"
  add_foreign_key "invites", "hosts"
end
