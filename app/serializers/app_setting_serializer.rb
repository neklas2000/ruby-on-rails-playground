class AppSettingSerializer
  include JSONAPI::Serializer

  set_key_transform :camel_lower
  set_type :app_setting
  attributes :language, :color_mode, :date_format,
             :time_format, :primary_action_position, :snackbar_position,
             :project_invitation, :project_changes, :new_project_report,
             :new_project_report_attach_pdf, :latest_project_report_changes, :latest_project_report_changes_attach_pdf,
             :user_id, :created_at, :updated_at
  has_one :user
end
