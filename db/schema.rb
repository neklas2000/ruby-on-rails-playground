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

ActiveRecord::Schema[8.1].define(version: 2025_12_19_221451) do
  create_table "activity_connections", charset: "utf8mb4", collation: "utf8mb4_0900_ai_ci", force: :cascade do |t|
    t.bigint "child_activity_id", null: false
    t.string "connection_type"
    t.datetime "created_at", null: false
    t.bigint "parent_activity_id", null: false
    t.datetime "updated_at", null: false
    t.index ["child_activity_id"], name: "index_activity_connections_on_child_activity_id"
    t.index ["parent_activity_id"], name: "index_activity_connections_on_parent_activity_id"
  end

  create_table "app_settings", charset: "utf8mb4", collation: "utf8mb4_0900_ai_ci", force: :cascade do |t|
    t.string "color_mode", default: "light", null: false
    t.datetime "created_at", null: false
    t.string "date_format", default: "MM/DD/YYYY", null: false
    t.string "language", default: "en", null: false
    t.boolean "latest_project_report_changes", default: true, null: false
    t.boolean "latest_project_report_changes_attach_pdf", default: true, null: false
    t.boolean "new_project_report", default: true, null: false
    t.boolean "new_project_report_attach_pdf", default: true, null: false
    t.string "primary_action_position", default: "bottom_right", null: false
    t.boolean "project_changes", default: true, null: false
    t.boolean "project_invitation", default: true, null: false
    t.string "snackbar_position", default: "top_right", null: false
    t.string "time_format", default: "h:mm A", null: false
    t.datetime "updated_at", null: false
    t.bigint "user_id", null: false
    t.index ["user_id"], name: "index_app_settings_on_user_id"
  end

  create_table "milestone_estimates", charset: "utf8mb4", collation: "utf8mb4_0900_ai_ci", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.date "estimated_date", null: false
    t.bigint "milestone_id", null: false
    t.date "report_date", null: false
    t.datetime "updated_at", null: false
    t.index ["milestone_id"], name: "index_milestone_estimates_on_milestone_id"
  end

  create_table "project_activities", charset: "utf8mb4", collation: "utf8mb4_0900_ai_ci", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.decimal "duration", precision: 6, scale: 2, null: false
    t.datetime "end_at"
    t.string "name", null: false
    t.bigint "project_id", null: false
    t.datetime "start_at"
    t.datetime "updated_at", null: false
    t.index ["project_id"], name: "index_project_activities_on_project_id"
  end

  create_table "project_members", charset: "utf8mb4", collation: "utf8mb4_0900_ai_ci", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.boolean "invite_pending", default: true, null: false
    t.bigint "project_id", null: false
    t.string "role"
    t.datetime "updated_at", null: false
    t.bigint "user_id", null: false
    t.index ["project_id"], name: "index_project_members_on_project_id"
    t.index ["user_id"], name: "index_project_members_on_user_id"
  end

  create_table "project_milestones", charset: "utf8mb4", collation: "utf8mb4_0900_ai_ci", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.boolean "is_reached", default: false, null: false
    t.string "name", limit: 50, null: false
    t.bigint "project_id", null: false
    t.datetime "updated_at", null: false
    t.index ["project_id"], name: "index_project_milestones_on_project_id"
  end

  create_table "project_report_appendixes", charset: "utf8mb4", collation: "utf8mb4_0900_ai_ci", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.bigint "file_id", null: false
    t.bigint "report_id", null: false
    t.datetime "updated_at", null: false
    t.index ["file_id"], name: "index_project_report_appendixes_on_file_id"
    t.index ["report_id"], name: "index_project_report_appendixes_on_report_id"
  end

  create_table "project_reports", charset: "utf8mb4", collation: "utf8mb4_0900_ai_ci", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.text "deliverables", null: false
    t.text "hazards", null: false
    t.text "objectives", null: false
    t.text "other", null: false
    t.bigint "project_id", null: false
    t.date "report_date", null: false
    t.integer "sequence_number", null: false
    t.datetime "updated_at", null: false
    t.index ["project_id"], name: "index_project_reports_on_project_id"
  end

  create_table "projects", charset: "utf8mb4", collation: "utf8mb4_0900_ai_ci", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "name", limit: 100, null: false
    t.date "official_end"
    t.date "official_start", null: false
    t.bigint "owner_id", null: false
    t.integer "report_interval", default: 7, null: false
    t.string "type", limit: 75
    t.datetime "updated_at", null: false
    t.index ["owner_id"], name: "index_projects_on_owner_id"
  end

  create_table "refresh_tokens", charset: "utf8mb4", collation: "utf8mb4_0900_ai_ci", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.datetime "expires_at"
    t.string "token"
    t.datetime "updated_at", null: false
    t.bigint "user_id", null: false
    t.index ["token"], name: "index_refresh_tokens_on_token"
    t.index ["user_id"], name: "index_refresh_tokens_on_user_id"
  end

  create_table "token_pairs", charset: "utf8mb4", collation: "utf8mb4_0900_ai_ci", force: :cascade do |t|
    t.string "access_token"
    t.datetime "access_token_expiration_date"
    t.datetime "created_at", null: false
    t.string "refresh_token"
    t.datetime "refresh_token_expiration_date"
    t.datetime "updated_at", null: false
    t.bigint "user_id", null: false
    t.index ["user_id"], name: "index_token_pairs_on_user_id", unique: true
  end

  create_table "uploaded_files", charset: "utf8mb4", collation: "utf8mb4_0900_ai_ci", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "mime_type", null: false
    t.string "name", null: false
    t.datetime "updated_at", null: false
    t.string "uri", null: false
    t.bigint "user_id", null: false
    t.index ["user_id"], name: "index_uploaded_files_on_user_id"
  end

  create_table "users", charset: "utf8mb4", collation: "utf8mb4_0900_ai_ci", force: :cascade do |t|
    t.string "academic_title", limit: 50
    t.datetime "created_at", null: false
    t.string "email", limit: 100, default: "", null: false
    t.boolean "email_verified", default: false, null: false
    t.string "encrypted_password", default: "", null: false
    t.string "first_name", limit: 50
    t.string "jti"
    t.string "last_name", limit: 50
    t.bigint "matriculation_number"
    t.string "phone_number"
    t.datetime "remember_created_at"
    t.datetime "reset_password_sent_at"
    t.string "reset_password_token"
    t.datetime "updated_at", null: false
    t.index ["email"], name: "index_users_on_email", unique: true
    t.index ["jti"], name: "index_users_on_jti"
    t.index ["reset_password_token"], name: "index_users_on_reset_password_token", unique: true
  end

  add_foreign_key "activity_connections", "project_activities", column: "child_activity_id"
  add_foreign_key "activity_connections", "project_activities", column: "parent_activity_id"
  add_foreign_key "app_settings", "users"
  add_foreign_key "milestone_estimates", "project_milestones", column: "milestone_id"
  add_foreign_key "project_activities", "projects"
  add_foreign_key "project_members", "projects"
  add_foreign_key "project_members", "users"
  add_foreign_key "project_milestones", "projects"
  add_foreign_key "project_report_appendixes", "project_reports", column: "report_id"
  add_foreign_key "project_report_appendixes", "uploaded_files", column: "file_id"
  add_foreign_key "project_reports", "projects"
  add_foreign_key "projects", "users", column: "owner_id"
  add_foreign_key "refresh_tokens", "users"
  add_foreign_key "token_pairs", "users"
  add_foreign_key "uploaded_files", "users"
end
