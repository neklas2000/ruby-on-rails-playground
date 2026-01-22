class CreateProjectReportAppendixes < ActiveRecord::Migration[8.1]
  def change
    create_table :project_report_appendixes do |t|
      t.references :file,
                   null: false,
                   foreign_key: { to_table: :uploaded_files }
      t.references :report,
                   null: false,
                   foreign_key: { to_table: :project_reports }

      t.timestamps
    end
  end
end
