# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `rails
# db:schema:load`. When creating a new database, `rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema.define(version: 2021_09_29_100634) do

  # These are extensions that must be enabled in order to support this database
  enable_extension "plpgsql"

  create_table "action_text_rich_texts", force: :cascade do |t|
    t.string "name", null: false
    t.text "body"
    t.string "record_type", null: false
    t.bigint "record_id", null: false
    t.datetime "created_at", precision: 6, null: false
    t.datetime "updated_at", precision: 6, null: false
    t.index ["record_type", "record_id", "name"], name: "index_action_text_rich_texts_uniqueness", unique: true
  end

  create_table "active_admin_comments", id: :serial, force: :cascade do |t|
    t.string "namespace"
    t.text "body"
    t.string "resource_type"
    t.integer "resource_id"
    t.string "author_type"
    t.integer "author_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["author_type", "author_id"], name: "index_active_admin_comments_on_author_type_and_author_id"
    t.index ["namespace"], name: "index_active_admin_comments_on_namespace"
    t.index ["resource_type", "resource_id"], name: "index_active_admin_comments_on_resource_type_and_resource_id"
  end

  create_table "active_storage_attachments", force: :cascade do |t|
    t.string "name", null: false
    t.string "record_type", null: false
    t.bigint "record_id", null: false
    t.bigint "blob_id", null: false
    t.datetime "created_at", null: false
    t.index ["blob_id"], name: "index_active_storage_attachments_on_blob_id"
    t.index ["record_type", "record_id", "name", "blob_id"], name: "index_active_storage_attachments_uniqueness", unique: true
  end

  create_table "active_storage_blobs", force: :cascade do |t|
    t.string "key", null: false
    t.string "filename", null: false
    t.string "content_type"
    t.text "metadata"
    t.bigint "byte_size", null: false
    t.string "checksum", null: false
    t.datetime "created_at", null: false
    t.index ["key"], name: "index_active_storage_blobs_on_key", unique: true
  end

  create_table "chat_conversation_groups", force: :cascade do |t|
    t.bigint "chat_conversation_id"
    t.bigint "user_group_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["chat_conversation_id"], name: "index_chat_conversation_groups_on_chat_conversation_id"
    t.index ["user_group_id", "chat_conversation_id"], name: "index_conversation_participants_on_group_id_and_conversation_id", unique: true
    t.index ["user_group_id"], name: "index_chat_conversation_groups_on_user_group_id"
  end

  create_table "chat_conversation_participants", force: :cascade do |t|
    t.bigint "chat_conversation_id"
    t.bigint "user_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.boolean "is_owner", default: false
    t.boolean "online", default: false
    t.integer "unread_messages_size", default: 0
    t.datetime "last_visited_at"
    t.boolean "favorite", default: false
    t.datetime "discarded_at"
    t.index ["chat_conversation_id"], name: "index_chat_conversation_participants_on_chat_conversation_id"
    t.index ["discarded_at"], name: "index_chat_conversation_participants_on_discarded_at"
    t.index ["user_id", "chat_conversation_id"], name: "index_conversation_participants_on_user_id_and_conversation_id", unique: true
    t.index ["user_id"], name: "index_chat_conversation_participants_on_user_id"
  end

  create_table "chat_conversations", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "name"
    t.integer "convo_mode", default: 0
    t.boolean "support", default: false
    t.index ["convo_mode"], name: "index_chat_conversations_on_convo_mode"
  end

  create_table "chat_message_attachments", force: :cascade do |t|
    t.bigint "chat_message_id", null: false
    t.bigint "attachment_id"
    t.string "attachment_type"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["attachment_type", "attachment_id"], name: "chat_message_attachments_index_on_attachment_type_and_id"
    t.index ["chat_message_id"], name: "index_chat_message_attachments_on_chat_message_id"
  end

  create_table "chat_messages", force: :cascade do |t|
    t.bigint "chat_conversation_id"
    t.bigint "user_id"
    t.text "body"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["chat_conversation_id"], name: "index_chat_messages_on_chat_conversation_id"
    t.index ["user_id"], name: "index_chat_messages_on_user_id"
  end

  create_table "ckeditor_assets", force: :cascade do |t|
    t.string "data_file_name", null: false
    t.string "data_content_type"
    t.integer "data_file_size"
    t.string "type", limit: 30
    t.integer "width"
    t.integer "height"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["type"], name: "index_ckeditor_assets_on_type"
  end

  create_table "companies", force: :cascade do |t|
    t.integer "user_id"
    t.string "name"
    t.string "content_page_slug"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.integer "company_type", default: 0
    t.integer "bbb_config", default: 0, null: false
    t.integer "global_config", default: 0, null: false
    t.string "full_name"
  end

  create_table "company_assignments", force: :cascade do |t|
    t.integer "company_id", null: false
    t.bigint "user_id", null: false
    t.bigint "company_group_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["company_group_id"], name: "index_company_assignments_on_company_group_id"
    t.index ["company_id"], name: "index_company_assignments_on_company_id"
    t.index ["user_id"], name: "index_company_assignments_on_user_id"
  end

  create_table "company_group_members", force: :cascade do |t|
    t.integer "group_id"
    t.integer "user_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["group_id"], name: "index_company_group_members_on_group_id"
    t.index ["user_id"], name: "index_company_group_members_on_user_id"
  end

  create_table "company_groups", force: :cascade do |t|
    t.integer "company_id"
    t.string "name"
    t.text "description"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["company_id"], name: "index_company_groups_on_company_id"
  end

  create_table "company_subject_users", id: false, force: :cascade do |t|
    t.integer "company_subject_id", null: false
    t.integer "user_id", null: false
  end

  create_table "company_subjects", force: :cascade do |t|
    t.integer "company_id", null: false
    t.string "title"
  end

  create_table "company_subjects_users", id: false, force: :cascade do |t|
    t.integer "user_id", null: false
    t.integer "subject_id", null: false
  end

  create_table "company_subscriptions", force: :cascade do |t|
    t.integer "company_id", null: false
    t.integer "user_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["company_id"], name: "index_company_subscriptions_on_company_id"
    t.index ["user_id"], name: "index_company_subscriptions_on_user_id"
  end

  create_table "course_categories", force: :cascade do |t|
    t.integer "position", default: 0
    t.string "slug"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["slug"], name: "index_course_categories_on_slug"
  end

  create_table "course_category_translations", force: :cascade do |t|
    t.integer "course_category_id", null: false
    t.string "locale", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "name"
    t.index ["course_category_id"], name: "index_course_category_translations_on_course_category_id"
    t.index ["locale"], name: "index_course_category_translations_on_locale"
  end

  create_table "course_entities", force: :cascade do |t|
    t.integer "user_id", null: false
    t.integer "course_category_id", null: false
    t.string "title", limit: 60, null: false
    t.string "sub_title", limit: 120
    t.text "description"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.integer "status", default: 0, null: false
    t.string "slug"
    t.string "type"
    t.integer "expiry_period"
    t.integer "promo_video_id"
    t.boolean "enabled_for_distribution", default: true
    t.index ["course_category_id"], name: "index_course_entities_on_course_category_id"
    t.index ["user_id"], name: "index_course_entities_on_user_id"
  end

  create_table "course_lection_links", force: :cascade do |t|
    t.integer "course_lection_id", null: false
    t.string "name", null: false
    t.string "url", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["course_lection_id"], name: "index_course_lection_links_on_course_lection_id"
  end

  create_table "course_lection_resources", force: :cascade do |t|
    t.integer "course_lection_id", null: false
    t.integer "content_id", null: false
    t.string "content_type", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["content_id", "content_type"], name: "index_course_lection_resources_on_content_id_and_content_type"
    t.index ["course_lection_id"], name: "index_course_lection_resources_on_course_lection_id"
  end

  create_table "course_lection_trackers", force: :cascade do |t|
    t.integer "lection_id", null: false
    t.datetime "completed_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.datetime "last_visited_at"
    t.integer "license_id", null: false
    t.index ["lection_id"], name: "index_course_lection_trackers_on_lection_id"
  end

  create_table "course_lections", force: :cascade do |t|
    t.integer "course_section_id", null: false
    t.string "title", limit: 80, null: false
    t.text "description"
    t.integer "content_id"
    t.string "content_type"
    t.integer "position", default: 0
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["content_id", "content_type"], name: "index_course_lections_on_content_id_and_content_type"
    t.index ["course_section_id"], name: "index_course_lections_on_course_section_id"
  end

  create_table "course_licenses", force: :cascade do |t|
    t.integer "user_id", null: false
    t.integer "course_id", null: false
    t.integer "order_id"
    t.integer "amount", default: 1
    t.datetime "expires_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.integer "group_id"
    t.datetime "started_at"
    t.string "type"
    t.integer "package_license_id"
    t.datetime "discarded_at"
    t.index ["course_id"], name: "index_course_licenses_on_course_id"
    t.index ["discarded_at"], name: "index_course_licenses_on_discarded_at"
    t.index ["user_id"], name: "index_course_licenses_on_user_id"
  end

  create_table "course_package_items", force: :cascade do |t|
    t.integer "package_id", null: false
    t.integer "course_id", null: false
    t.datetime "created_at", precision: 6, null: false
    t.datetime "updated_at", precision: 6, null: false
    t.integer "position", default: 0
    t.index ["course_id"], name: "index_course_package_items_on_course_id"
    t.index ["package_id"], name: "index_course_package_items_on_package_id"
  end

  create_table "course_prices", force: :cascade do |t|
    t.integer "course_id", null: false
    t.decimal "price", precision: 10, scale: 2, default: "0.0"
    t.string "currency", limit: 10
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.decimal "discount_price", precision: 10, scale: 2, default: "0.0"
    t.index ["course_id"], name: "index_course_prices_on_course_id"
  end

  create_table "course_sections", force: :cascade do |t|
    t.integer "course_id", null: false
    t.string "title", limit: 80, null: false
    t.text "description"
    t.integer "position", default: 0
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["course_id"], name: "index_course_sections_on_course_id"
  end

  create_table "course_transformation_books", force: :cascade do |t|
    t.integer "license_id", null: false
    t.integer "status", default: 0, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["license_id"], name: "index_course_transformation_books_on_license_id"
  end

  create_table "course_transformation_surveys", force: :cascade do |t|
    t.integer "license_id", null: false
    t.string "email"
    t.string "full_name"
    t.string "birthdate"
    t.string "birthtime"
    t.string "city"
    t.string "mother_name"
    t.string "mother_birthdate"
    t.string "father_name"
    t.string "father_birthdate"
    t.integer "time_per_day"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "gender"
    t.index ["license_id"], name: "index_course_transformation_surveys_on_license_id"
  end

  create_table "course_transformation_task_items", force: :cascade do |t|
    t.integer "task_id", null: false
    t.string "template_name", null: false
    t.datetime "completed_at"
    t.integer "position", default: 0
    t.boolean "family_tree", default: false
    t.string "ancestor_name"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.integer "generation_number"
    t.string "gender_line"
    t.index ["task_id"], name: "index_course_transformation_task_items_on_task_id"
  end

  create_table "course_transformation_tasks", force: :cascade do |t|
    t.integer "license_id", null: false
    t.integer "position", default: 0
    t.datetime "completed_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["license_id"], name: "index_course_transformation_tasks_on_license_id"
  end

  create_table "exception_tracks", id: :serial, force: :cascade do |t|
    t.string "title"
    t.text "body"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "friendly_id_slugs", force: :cascade do |t|
    t.string "slug", null: false
    t.integer "sluggable_id", null: false
    t.string "sluggable_type", limit: 50
    t.string "scope"
    t.datetime "created_at"
    t.string "locale"
    t.index ["locale"], name: "index_friendly_id_slugs_on_locale"
    t.index ["slug", "sluggable_type", "locale"], name: "index_friendly_id_slugs_on_slug_and_sluggable_type_and_locale"
    t.index ["slug", "sluggable_type", "scope", "locale"], name: "index_friendly_id_slugs_uniqueness", unique: true
    t.index ["sluggable_type", "sluggable_id"], name: "index_friendly_id_slugs_on_sluggable_type_and_sluggable_id"
  end

  create_table "group_contents", force: :cascade do |t|
    t.integer "group_id"
    t.bigint "contentable_id"
    t.string "contentable_type"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["contentable_type", "contentable_id"], name: "user_group_content_index"
  end

  create_table "group_members", force: :cascade do |t|
    t.integer "group_id"
    t.integer "user_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.integer "role", default: 0, null: false
    t.index ["group_id"], name: "index_group_members_on_group_id"
    t.index ["user_id"], name: "index_group_members_on_user_id"
  end

  create_table "group_members_imports", force: :cascade do |t|
    t.integer "group_id"
    t.string "file"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.boolean "send_invitation", default: false
  end

  create_table "groups", force: :cascade do |t|
    t.integer "user_id"
    t.string "name"
    t.text "description"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.integer "company_group_id"
    t.bigint "company_assignment_id"
    t.integer "company_id"
    t.datetime "discarded_at"
    t.index ["company_id"], name: "index_groups_on_company_id"
    t.index ["discarded_at"], name: "index_groups_on_discarded_at"
    t.index ["user_id"], name: "index_groups_on_user_id"
  end

  create_table "homework_attachments", force: :cascade do |t|
    t.bigint "homework_id", null: false
    t.bigint "attachable_id", null: false
    t.string "attachable_type", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["attachable_id", "attachable_type"], name: "index_user_hw_att_on_attachable_id_and_attachable_type"
    t.index ["homework_id"], name: "index_homework_attachments_on_homework_id"
  end

  create_table "homework_groups", force: :cascade do |t|
    t.bigint "group_id", null: false
    t.bigint "homework_id", null: false
  end

  create_table "homework_submission_attachments", force: :cascade do |t|
    t.bigint "submission_id", null: false
    t.bigint "attachable_id", null: false
    t.string "attachable_type", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["attachable_id", "attachable_type"], name: "index_user_hsw_att_on_attachable_id_and_attachable_type"
    t.index ["submission_id"], name: "index_homework_submission_attachments_on_submission_id"
  end

  create_table "homework_submissions", force: :cascade do |t|
    t.bigint "user_id", null: false
    t.bigint "homework_id", null: false
    t.json "attachments"
    t.integer "status", default: 0
    t.text "comment"
    t.text "description"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.integer "score"
    t.datetime "accepted_at"
    t.datetime "rejected_at"
  end

  create_table "homeworks", force: :cascade do |t|
    t.bigint "user_id", null: false
    t.string "title"
    t.text "description"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.integer "subject_id"
    t.integer "meeting_id"
    t.index ["user_id"], name: "index_homeworks_on_user_id"
  end

  create_table "inquiries", force: :cascade do |t|
    t.string "name"
    t.string "email"
    t.text "message"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "instructions", force: :cascade do |t|
    t.string "title", null: false
    t.text "body"
    t.string "video_uid"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "instructions_roles", id: false, force: :cascade do |t|
    t.integer "instruction_id", null: false
    t.integer "role_id", null: false
  end

  create_table "invitation_users", force: :cascade do |t|
    t.integer "invitation_id", null: false
    t.integer "user_id", null: false
    t.datetime "created_at", precision: 6, null: false
    t.datetime "updated_at", precision: 6, null: false
    t.index ["invitation_id"], name: "index_invitation_users_on_invitation_id"
    t.index ["user_id"], name: "index_invitation_users_on_user_id"
  end

  create_table "invitations", force: :cascade do |t|
    t.integer "tutor_id"
    t.integer "user_id"
    t.string "phone", limit: 32
    t.string "phone_e164", limit: 32
    t.string "key", limit: 40
    t.datetime "approved_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.integer "sent_times", default: 0
    t.integer "group_id"
    t.integer "mode", default: 0
    t.integer "company_id"
    t.string "email"
    t.datetime "expires_at"
    t.index ["key"], name: "index_invitations_on_key"
    t.index ["mode"], name: "index_invitations_on_mode"
  end

  create_table "meeting_attendees", force: :cascade do |t|
    t.integer "user_id"
    t.integer "meeting_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.integer "session_id"
    t.index ["meeting_id"], name: "index_meeting_attendees_on_meeting_id"
    t.index ["user_id"], name: "index_meeting_attendees_on_user_id"
  end

  create_table "meeting_groups", force: :cascade do |t|
    t.integer "meeting_id", null: false
    t.integer "user_group_id", null: false
    t.index ["meeting_id"], name: "index_meeting_groups_on_meeting_id"
    t.index ["user_group_id"], name: "index_meeting_groups_on_user_group_id"
  end

  create_table "meeting_participants", force: :cascade do |t|
    t.integer "user_id"
    t.integer "meeting_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["meeting_id"], name: "index_meeting_participants_on_meeting_id"
    t.index ["user_id"], name: "index_meeting_participants_on_user_id"
  end

  create_table "meeting_recording_users", force: :cascade do |t|
    t.integer "recording_id", null: false
    t.integer "user_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["recording_id"], name: "index_meeting_recording_users_on_recording_id"
    t.index ["user_id"], name: "index_meeting_recording_users_on_user_id"
  end

  create_table "meeting_recordings", force: :cascade do |t|
    t.integer "user_id", null: false
    t.integer "meeting_id"
    t.integer "session_id"
    t.string "bbb_meeting_id", null: false
    t.string "bbb_internal_meeting_id", null: false
    t.string "bbb_recording_id", null: false
    t.string "name"
    t.string "url"
    t.datetime "start_time"
    t.datetime "end_time"
    t.integer "visibility", default: 0
    t.bigint "length", default: 0
    t.bigint "size", default: 0
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["meeting_id"], name: "index_meeting_recordings_on_meeting_id"
    t.index ["session_id"], name: "index_meeting_recordings_on_session_id"
    t.index ["user_id"], name: "index_meeting_recordings_on_user_id"
  end

  create_table "meeting_sessions", force: :cascade do |t|
    t.integer "meeting_id", null: false
    t.string "bbb_meeting_id", null: false
    t.string "bbb_internal_meeting_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["meeting_id"], name: "index_meeting_sessions_on_meeting_id"
  end

  create_table "meetings", force: :cascade do |t|
    t.integer "user_id"
    t.string "name"
    t.text "description"
    t.string "uid"
    t.datetime "start_time"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "time_zone", default: "UTC"
    t.boolean "public"
    t.string "bbb_id"
    t.integer "sessions", default: 0
    t.string "settings", default: "{ }"
    t.string "moderator_pw"
    t.string "attendee_pw"
    t.boolean "default"
    t.text "recurring"
    t.integer "creator_id"
    t.boolean "send_email", default: false
    t.integer "access_mode", default: 0
    t.bigint "group_id"
    t.integer "chat_conversation_id"
    t.integer "company_id"
    t.integer "company_group_id"
    t.datetime "end_date"
    t.index ["access_mode"], name: "index_meetings_on_access_mode"
    t.index ["bbb_id"], name: "index_meetings_on_bbb_id"
    t.index ["name"], name: "index_meetings_on_name"
    t.index ["uid"], name: "index_meetings_on_uid"
    t.index ["user_id"], name: "index_meetings_on_user_id"
  end

  create_table "notifications", force: :cascade do |t|
    t.integer "user_id", null: false
    t.string "source_type"
    t.bigint "source_id"
    t.boolean "is_read", default: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.integer "originator_id"
    t.integer "topic", default: 0
    t.index ["source_type", "source_id"], name: "index_notifications_on_source_type_and_source_id"
    t.index ["user_id"], name: "index_notifications_on_user_id"
  end

  create_table "occupation_translations", force: :cascade do |t|
    t.integer "occupation_id", null: false
    t.string "locale", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "title"
    t.index ["locale"], name: "index_occupation_translations_on_locale"
    t.index ["occupation_id"], name: "index_occupation_translations_on_occupation_id"
  end

  create_table "occupations", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "slug"
    t.integer "parent_id"
    t.integer "position", default: 0
    t.index ["slug"], name: "index_occupations_on_slug", unique: true
  end

  create_table "occupations_users", id: false, force: :cascade do |t|
    t.bigint "user_id", null: false
    t.bigint "occupation_id", null: false
  end

  create_table "personal_page_translations", force: :cascade do |t|
    t.integer "personal_page_id", null: false
    t.string "locale", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.text "description"
    t.text "short_description"
    t.index ["locale"], name: "index_personal_page_translations_on_locale"
    t.index ["personal_page_id"], name: "index_personal_page_translations_on_personal_page_id"
  end

  create_table "personal_pages", force: :cascade do |t|
    t.integer "user_id"
    t.string "subdomain"
    t.string "user_avatar"
    t.boolean "published"
    t.boolean "show_ru_version", default: false
    t.boolean "show_en_version", default: false
    t.integer "company_id"
    t.index ["user_id"], name: "index_personal_pages_on_user_id"
  end

  create_table "potential_tutors", force: :cascade do |t|
    t.integer "user_id"
    t.text "message"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["user_id"], name: "index_potential_tutors_on_user_id"
  end

  create_table "refinery_authentication_devise_roles", id: :serial, force: :cascade do |t|
    t.string "title"
  end

  create_table "refinery_authentication_devise_roles_users", id: false, force: :cascade do |t|
    t.integer "user_id"
    t.integer "role_id"
    t.index ["role_id", "user_id"], name: "refinery_roles_users_role_id_user_id"
    t.index ["user_id", "role_id"], name: "refinery_roles_users_user_id_role_id"
  end

  create_table "refinery_authentication_devise_user_plugins", id: :serial, force: :cascade do |t|
    t.integer "user_id"
    t.string "name"
    t.integer "position"
    t.index ["name"], name: "index_refinery_authentication_devise_user_plugins_on_name"
    t.index ["user_id", "name"], name: "refinery_user_plugins_user_id_name", unique: true
  end

  create_table "refinery_authentication_devise_users", id: :serial, force: :cascade do |t|
    t.string "username", null: false
    t.string "email", null: false
    t.string "encrypted_password", null: false
    t.datetime "current_sign_in_at"
    t.datetime "last_sign_in_at"
    t.string "current_sign_in_ip"
    t.string "last_sign_in_ip"
    t.integer "sign_in_count"
    t.datetime "remember_created_at"
    t.string "reset_password_token"
    t.datetime "reset_password_sent_at"
    t.datetime "created_at"
    t.datetime "updated_at"
    t.string "slug"
    t.string "full_name"
    t.index ["id"], name: "index_refinery_authentication_devise_users_on_id"
    t.index ["slug"], name: "index_refinery_authentication_devise_users_on_slug"
  end

  create_table "refinery_blog_categories", id: :serial, force: :cascade do |t|
    t.datetime "created_at"
    t.datetime "updated_at"
    t.string "slug"
    t.index ["id"], name: "index_refinery_blog_categories_on_id"
    t.index ["slug"], name: "index_refinery_blog_categories_on_slug"
  end

  create_table "refinery_blog_categories_blog_posts", id: :serial, force: :cascade do |t|
    t.integer "blog_category_id"
    t.integer "blog_post_id"
    t.index ["blog_category_id", "blog_post_id"], name: "index_blog_categories_blog_posts_on_bc_and_bp"
  end

  create_table "refinery_blog_category_translations", force: :cascade do |t|
    t.integer "refinery_blog_category_id", null: false
    t.string "locale", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "title"
    t.string "slug"
    t.index ["locale"], name: "index_refinery_blog_category_translations_on_locale"
    t.index ["refinery_blog_category_id"], name: "index_a0315945e6213bbe0610724da0ee2de681b77c31"
  end

  create_table "refinery_blog_comments", id: :serial, force: :cascade do |t|
    t.integer "blog_post_id"
    t.boolean "spam"
    t.string "name"
    t.string "email"
    t.text "body"
    t.string "state"
    t.datetime "created_at"
    t.datetime "updated_at"
    t.index ["blog_post_id"], name: "index_refinery_blog_comments_on_blog_post_id"
    t.index ["id"], name: "index_refinery_blog_comments_on_id"
  end

  create_table "refinery_blog_post_translations", force: :cascade do |t|
    t.integer "refinery_blog_post_id", null: false
    t.string "locale", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.text "body"
    t.text "custom_teaser"
    t.string "custom_url"
    t.string "slug"
    t.string "title"
    t.index ["locale"], name: "index_refinery_blog_post_translations_on_locale"
    t.index ["refinery_blog_post_id"], name: "index_refinery_blog_post_translations_on_refinery_blog_post_id"
  end

  create_table "refinery_blog_posts", id: :serial, force: :cascade do |t|
    t.string "title"
    t.text "body"
    t.boolean "draft"
    t.datetime "published_at"
    t.datetime "created_at"
    t.datetime "updated_at"
    t.integer "user_id"
    t.string "custom_url"
    t.text "custom_teaser"
    t.string "source_url"
    t.string "source_url_title"
    t.integer "access_count", default: 0
    t.string "slug"
    t.string "username"
    t.index ["access_count"], name: "index_refinery_blog_posts_on_access_count"
    t.index ["id"], name: "index_refinery_blog_posts_on_id"
    t.index ["slug"], name: "index_refinery_blog_posts_on_slug"
  end

  create_table "refinery_image_page_translations", force: :cascade do |t|
    t.integer "refinery_image_page_id", null: false
    t.string "locale", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.text "caption"
    t.index ["locale"], name: "index_refinery_image_page_translations_on_locale"
    t.index ["refinery_image_page_id"], name: "index_186c9a170a0ab319c675aa80880ce155d8f47244"
  end

  create_table "refinery_image_pages", force: :cascade do |t|
    t.integer "image_id"
    t.integer "page_id"
    t.integer "position"
    t.text "caption"
    t.string "page_type", default: "page"
    t.index ["image_id"], name: "index_refinery_image_pages_on_image_id"
    t.index ["page_id"], name: "index_refinery_image_pages_on_page_id"
  end

  create_table "refinery_image_slide_translations", force: :cascade do |t|
    t.integer "refinery_image_slide_id", null: false
    t.string "locale", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "title"
    t.string "caption"
    t.string "link_url"
    t.text "body"
    t.index ["locale"], name: "index_refinery_image_slide_translations_on_locale"
    t.index ["refinery_image_slide_id"], name: "index_5ac35453397a11bd57cdf12fa8d7a3d98afd3e0e"
  end

  create_table "refinery_image_slides", force: :cascade do |t|
    t.string "title"
    t.integer "position"
    t.integer "image_slideshow_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.integer "image_id"
    t.string "caption"
    t.string "link_url"
  end

  create_table "refinery_image_slideshows", force: :cascade do |t|
    t.string "title"
    t.integer "position"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.text "js_config"
    t.string "height"
    t.string "width"
  end

  create_table "refinery_image_translations", force: :cascade do |t|
    t.integer "refinery_image_id", null: false
    t.string "locale", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "image_alt"
    t.string "image_title"
    t.index ["locale"], name: "index_refinery_image_translations_on_locale"
    t.index ["refinery_image_id"], name: "index_refinery_image_translations_on_refinery_image_id"
  end

  create_table "refinery_images", id: :serial, force: :cascade do |t|
    t.string "image_mime_type"
    t.string "image_name"
    t.integer "image_size"
    t.integer "image_width"
    t.integer "image_height"
    t.string "image_uid"
    t.datetime "created_at"
    t.datetime "updated_at"
  end

  create_table "refinery_inquiries_inquiries", id: :serial, force: :cascade do |t|
    t.string "name"
    t.string "email"
    t.string "phone"
    t.text "message"
    t.boolean "spam", default: false
    t.datetime "created_at"
    t.datetime "updated_at"
    t.string "company"
    t.index ["id"], name: "index_refinery_inquiries_inquiries_on_id"
  end

  create_table "refinery_page_part_translations", force: :cascade do |t|
    t.integer "refinery_page_part_id", null: false
    t.string "locale", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.text "body"
    t.index ["locale"], name: "index_refinery_page_part_translations_on_locale"
    t.index ["refinery_page_part_id"], name: "index_refinery_page_part_translations_on_refinery_page_part_id"
  end

  create_table "refinery_page_parts", id: :serial, force: :cascade do |t|
    t.integer "refinery_page_id"
    t.string "slug"
    t.integer "position"
    t.datetime "created_at"
    t.datetime "updated_at"
    t.string "title"
    t.index ["id"], name: "index_refinery_page_parts_on_id"
    t.index ["refinery_page_id"], name: "index_refinery_page_parts_on_refinery_page_id"
  end

  create_table "refinery_page_translations", force: :cascade do |t|
    t.integer "refinery_page_id", null: false
    t.string "locale", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "title"
    t.string "custom_slug"
    t.string "menu_title"
    t.string "slug"
    t.index ["locale"], name: "index_refinery_page_translations_on_locale"
    t.index ["refinery_page_id"], name: "index_refinery_page_translations_on_refinery_page_id"
  end

  create_table "refinery_pages", id: :serial, force: :cascade do |t|
    t.integer "parent_id"
    t.string "path"
    t.boolean "show_in_menu", default: true
    t.string "link_url"
    t.string "menu_match"
    t.boolean "deletable", default: true
    t.boolean "draft", default: false
    t.boolean "skip_to_first_child", default: false
    t.integer "lft"
    t.integer "rgt"
    t.integer "depth"
    t.string "view_template"
    t.string "layout_template"
    t.datetime "created_at"
    t.datetime "updated_at"
    t.integer "children_count", default: 0, null: false
    t.index ["depth"], name: "index_refinery_pages_on_depth"
    t.index ["id"], name: "index_refinery_pages_on_id"
    t.index ["lft"], name: "index_refinery_pages_on_lft"
    t.index ["parent_id"], name: "index_refinery_pages_on_parent_id"
    t.index ["rgt"], name: "index_refinery_pages_on_rgt"
  end

  create_table "refinery_resource_translations", force: :cascade do |t|
    t.integer "refinery_resource_id", null: false
    t.string "locale", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "resource_title"
    t.index ["locale"], name: "index_refinery_resource_translations_on_locale"
    t.index ["refinery_resource_id"], name: "index_refinery_resource_translations_on_refinery_resource_id"
  end

  create_table "refinery_resources", id: :serial, force: :cascade do |t|
    t.string "file_mime_type"
    t.string "file_name"
    t.integer "file_size"
    t.string "file_uid"
    t.string "file_ext"
    t.datetime "created_at"
    t.datetime "updated_at"
  end

  create_table "refinery_settings", id: :serial, force: :cascade do |t|
    t.string "name"
    t.text "value"
    t.boolean "destroyable", default: true
    t.string "scoping"
    t.boolean "restricted", default: false
    t.string "form_value_type"
    t.datetime "created_at"
    t.datetime "updated_at"
    t.string "slug"
    t.string "title"
    t.index ["name"], name: "index_refinery_settings_on_name"
  end

  create_table "roles", id: :serial, force: :cascade do |t|
    t.string "name"
    t.string "resource_type"
    t.integer "resource_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["name", "resource_type", "resource_id"], name: "index_roles_on_name_and_resource_type_and_resource_id"
    t.index ["name"], name: "index_roles_on_name"
    t.index ["resource_type", "resource_id"], name: "index_roles_on_resource_type_and_resource_id"
  end

  create_table "rooms", id: :serial, force: :cascade do |t|
    t.integer "user_id"
    t.string "name"
    t.string "uid"
    t.string "bbb_id"
    t.integer "sessions", default: 0
    t.datetime "last_session"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "room_settings", default: "{ }"
    t.string "moderator_pw"
    t.string "attendee_pw"
    t.integer "meeting_id"
    t.index ["bbb_id"], name: "index_rooms_on_bbb_id"
    t.index ["last_session"], name: "index_rooms_on_last_session"
    t.index ["meeting_id"], name: "index_rooms_on_meeting_id"
    t.index ["name"], name: "index_rooms_on_name"
    t.index ["sessions"], name: "index_rooms_on_sessions"
    t.index ["uid"], name: "index_rooms_on_uid"
    t.index ["user_id"], name: "index_rooms_on_user_id"
  end

  create_table "rpush_apps", force: :cascade do |t|
    t.string "name", null: false
    t.string "environment"
    t.text "certificate"
    t.string "password"
    t.integer "connections", default: 1, null: false
    t.datetime "created_at", precision: 6, null: false
    t.datetime "updated_at", precision: 6, null: false
    t.string "type", null: false
    t.string "auth_key"
    t.string "client_id"
    t.string "client_secret"
    t.string "access_token"
    t.datetime "access_token_expiration"
    t.text "apn_key"
    t.string "apn_key_id"
    t.string "team_id"
    t.string "bundle_id"
    t.boolean "feedback_enabled", default: true
  end

  create_table "rpush_feedback", force: :cascade do |t|
    t.string "device_token"
    t.datetime "failed_at", null: false
    t.datetime "created_at", precision: 6, null: false
    t.datetime "updated_at", precision: 6, null: false
    t.integer "app_id"
    t.index ["device_token"], name: "index_rpush_feedback_on_device_token"
  end

  create_table "rpush_notifications", force: :cascade do |t|
    t.integer "badge"
    t.string "device_token"
    t.string "sound"
    t.text "alert"
    t.text "data"
    t.integer "expiry", default: 86400
    t.boolean "delivered", default: false, null: false
    t.datetime "delivered_at"
    t.boolean "failed", default: false, null: false
    t.datetime "failed_at"
    t.integer "error_code"
    t.text "error_description"
    t.datetime "deliver_after"
    t.datetime "created_at", precision: 6, null: false
    t.datetime "updated_at", precision: 6, null: false
    t.boolean "alert_is_json", default: false, null: false
    t.string "type", null: false
    t.string "collapse_key"
    t.boolean "delay_while_idle", default: false, null: false
    t.text "registration_ids"
    t.integer "app_id", null: false
    t.integer "retries", default: 0
    t.string "uri"
    t.datetime "fail_after"
    t.boolean "processing", default: false, null: false
    t.integer "priority"
    t.text "url_args"
    t.string "category"
    t.boolean "content_available", default: false, null: false
    t.text "notification"
    t.boolean "mutable_content", default: false, null: false
    t.string "external_device_id"
    t.string "thread_id"
    t.boolean "dry_run", default: false, null: false
    t.boolean "sound_is_json", default: false
    t.index ["delivered", "failed", "processing", "deliver_after", "created_at"], name: "index_rpush_notifications_multi", where: "((NOT delivered) AND (NOT failed))"
  end

  create_table "seo_meta", id: :serial, force: :cascade do |t|
    t.integer "seo_meta_id"
    t.string "seo_meta_type"
    t.string "browser_title"
    t.text "meta_description"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["id"], name: "index_seo_meta_on_id"
    t.index ["seo_meta_id", "seo_meta_type"], name: "id_type_index_on_seo_meta"
  end

  create_table "shop_line_items", force: :cascade do |t|
    t.integer "quantity", default: 1
    t.integer "content_id"
    t.string "content_type"
    t.integer "order_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["content_id", "content_type"], name: "index_shop_line_items_on_content_id_and_content_type"
  end

  create_table "shop_orders", force: :cascade do |t|
    t.string "number", limit: 32
    t.integer "state", default: 0, null: false
    t.integer "user_id"
    t.string "email"
    t.datetime "completed_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "shop_payments", force: :cascade do |t|
    t.integer "order_id"
    t.integer "response_code"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.integer "reason_code"
    t.text "reason_code_description"
  end

  create_table "storage_documents", force: :cascade do |t|
    t.integer "user_id"
    t.integer "access_level"
    t.string "title"
    t.string "attachment"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.text "description"
    t.boolean "is_free", default: false
    t.string "file_orig_name"
    t.string "file_url"
    t.bigint "file_size"
    t.string "file_type", limit: 255
    t.string "file_uid"
    t.integer "status"
    t.integer "document_category_id"
    t.datetime "discarded_at"
    t.index ["discarded_at"], name: "index_storage_documents_on_discarded_at"
    t.index ["document_category_id"], name: "index_storage_documents_on_document_category_id"
    t.index ["user_id"], name: "index_storage_documents_on_user_id"
  end

  create_table "storage_files", force: :cascade do |t|
    t.bigint "user_id", null: false
    t.bigint "folder_id"
    t.bigint "content_id", null: false
    t.string "content_type", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.integer "position", default: 0
    t.datetime "discarded_at"
    t.string "name"
    t.bigint "creator_id"
    t.text "description"
    t.index ["content_id", "content_type"], name: "index_storage_files_on_content_id_and_content_type"
    t.index ["discarded_at"], name: "index_storage_files_on_discarded_at"
    t.index ["folder_id"], name: "index_storage_files_on_folder_id"
    t.index ["user_id"], name: "index_storage_files_on_user_id"
  end

  create_table "storage_folders", force: :cascade do |t|
    t.bigint "user_id", null: false
    t.string "name"
    t.string "ancestry"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.integer "position", default: 0
    t.bigint "chat_conversation_id"
    t.boolean "conversation_folder", default: false
    t.bigint "belongable_id"
    t.string "belongable_type"
    t.boolean "homeworks_folder", default: false
    t.boolean "public", default: false
    t.index ["ancestry"], name: "index_storage_folders_on_ancestry"
    t.index ["user_id"], name: "index_storage_folders_on_user_id"
  end

  create_table "storage_video_time_stamps", force: :cascade do |t|
    t.integer "video_id"
    t.string "title"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.boolean "default", default: false
    t.integer "time_from_min", default: 0
    t.integer "time_from_sec", default: 0
    t.integer "time_to_min", default: 0
    t.integer "time_to_sec", default: 0
    t.index ["video_id"], name: "index_storage_video_time_stamps_on_video_id"
  end

  create_table "storage_videos", force: :cascade do |t|
    t.integer "user_id"
    t.string "title"
    t.text "description"
    t.integer "access_level", default: 0
    t.string "file_orig_name"
    t.string "file_url"
    t.bigint "file_size"
    t.string "file_type", limit: 32
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "file_uid"
    t.integer "status", default: 0
    t.integer "video_category_id"
    t.integer "position", default: 0
    t.boolean "is_free", default: false
    t.datetime "discarded_at"
    t.bigint "duration"
    t.boolean "multiformat", default: false
    t.index ["discarded_at"], name: "index_storage_videos_on_discarded_at"
    t.index ["user_id"], name: "index_storage_videos_on_user_id"
  end

  create_table "subscriptions", force: :cascade do |t|
    t.integer "tutor_id"
    t.integer "user_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "survey_answers", force: :cascade do |t|
    t.integer "survey_id", null: false
    t.integer "question_id", null: false
    t.integer "user_id", null: false
    t.string "data"
    t.integer "license_id"
    t.index ["question_id"], name: "index_survey_answers_on_question_id"
    t.index ["survey_id"], name: "index_survey_answers_on_survey_id"
    t.index ["user_id"], name: "index_survey_answers_on_user_id"
  end

  create_table "survey_entities", force: :cascade do |t|
    t.string "user_id", null: false
    t.string "name"
    t.integer "course_id", null: false
    t.index ["user_id"], name: "index_survey_entities_on_user_id"
  end

  create_table "survey_questions", force: :cascade do |t|
    t.integer "survey_id", null: false
    t.string "name"
    t.integer "qtype", default: 0, null: false
    t.string "options", array: true
    t.boolean "required"
    t.integer "position", default: 0
    t.index ["survey_id"], name: "index_survey_questions_on_survey_id"
  end

  create_table "taggings", id: :serial, force: :cascade do |t|
    t.integer "tag_id"
    t.string "taggable_type"
    t.integer "taggable_id"
    t.string "tagger_type"
    t.integer "tagger_id"
    t.string "context"
    t.datetime "created_at"
    t.index ["tag_id", "taggable_id", "taggable_type", "context", "tagger_id", "tagger_type"], name: "taggings_idx", unique: true
  end

  create_table "tags", id: :serial, force: :cascade do |t|
    t.string "name"
    t.integer "taggings_count", default: 0
    t.index ["name"], name: "index_tags_on_name", unique: true
  end

  create_table "tutor_profiles", force: :cascade do |t|
    t.integer "user_id"
    t.float "video_size_limit", default: 1.8
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.float "document_size_limit", default: 0.2
    t.float "file_storage_limit", default: 30.0
    t.string "bank_mid"
    t.index ["user_id"], name: "index_tutor_profiles_on_user_id"
  end

  create_table "user_pins", id: :serial, force: :cascade do |t|
    t.integer "user_id"
    t.string "code", limit: 5
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "error_message"
    t.integer "action_type", default: 0
    t.index ["user_id"], name: "index_user_pins_on_user_id"
  end

  create_table "user_schedule_items", id: :serial, force: :cascade do |t|
    t.integer "user_id"
    t.datetime "start_time"
    t.datetime "end_time"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "users", id: :serial, force: :cascade do |t|
    t.string "uid"
    t.string "username"
    t.string "email"
    t.string "password_digest"
    t.boolean "accepted_terms", default: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.boolean "email_verified", default: false
    t.string "language", default: "default"
    t.string "reset_digest"
    t.datetime "reset_sent_at"
    t.string "activation_digest"
    t.datetime "activated_at"
    t.string "phone"
    t.boolean "phone_verified", default: false
    t.integer "lesson_duration", default: 60
    t.string "avatar"
    t.string "first_name"
    t.string "last_name"
    t.string "phone_e164"
    t.string "time_zone", default: "UTC"
    t.integer "company_id"
    t.boolean "online", default: false
    t.string "remember_token"
    t.boolean "simple_user", default: false
    t.integer "notifications_config", default: 0, null: false
    t.string "firebase_id"
    t.datetime "app_registered_at"
    t.index ["company_id"], name: "index_users_on_company_id"
    t.index ["password_digest"], name: "index_users_on_password_digest", unique: true
  end

  create_table "users_roles", id: false, force: :cascade do |t|
    t.integer "user_id"
    t.integer "role_id"
    t.index ["role_id"], name: "index_users_roles_on_role_id"
    t.index ["user_id", "role_id"], name: "index_users_roles_on_user_id_and_role_id"
    t.index ["user_id"], name: "index_users_roles_on_user_id"
  end

  add_foreign_key "active_storage_attachments", "active_storage_blobs", column: "blob_id"
  add_foreign_key "chat_conversation_groups", "chat_conversations"
  add_foreign_key "chat_conversation_groups", "groups", column: "user_group_id"
  add_foreign_key "chat_conversation_participants", "chat_conversations", on_delete: :cascade
  add_foreign_key "chat_conversation_participants", "users"
  add_foreign_key "chat_messages", "chat_conversations"
  add_foreign_key "chat_messages", "users"
end
