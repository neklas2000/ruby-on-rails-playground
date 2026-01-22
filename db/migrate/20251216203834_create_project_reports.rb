class CreateProjectReports < ActiveRecord::Migration[8.1]
  def change
    create_table :project_reports do |t|
      t.integer :sequence_number, null: false
      t.date :report_date, null: false
      t.text :deliverables, null: false
      t.text :hazards, null: false
      t.text :objectives, null: false
      t.text :other, null: false

      t.references :project, null: false, foreign_key: true

      t.timestamps
    end
  end
end
