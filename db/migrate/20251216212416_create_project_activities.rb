class CreateProjectActivities < ActiveRecord::Migration[8.1]
  def change
    create_table :project_activities do |t|
      t.string :name, null: false
      t.decimal :duration, null: false, precision: 6, scale: 2
      t.datetime :start_at, null: true, default: nil
      t.datetime :end_at, null: true, default: nil

      t.references :project, null: false, foreign_key: true

      t.timestamps
    end
  end
end
