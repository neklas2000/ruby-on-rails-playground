class CreateAppSettings < ActiveRecord::Migration[8.1]
  def change
    create_table :app_settings do |t|
      t.string :language, null: false, default: "en"
      t.string :color_mode, null: false, default: "light"
      t.string :date_format, null: false, default: "MM/DD/YYYY"
      t.string :time_format, null: false, default: "h:mm A"
      t.string :primary_action_position, null: false, default: "bottom_right"
      t.string :snackbar_position, null: false, default: "top_right"
      t.boolean :project_invitation, null: false, default: true
      t.boolean :project_changes, null: false, default: true
      t.boolean :new_project_report, null: false, default: true
      t.boolean :new_project_report_attach_pdf, null: false, default: true
      t.boolean :latest_project_report_changes, null: false, default: true
      t.boolean :latest_project_report_changes_attach_pdf, null: false, default: true

      t.references :user, null: false, foreign_key: true

      t.timestamps
    end
  end
end
