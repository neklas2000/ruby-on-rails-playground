class CreateProjectMilestones < ActiveRecord::Migration[8.1]
  def change
    create_table :project_milestones do |t|
      t.string :name, limit: 50, null: false
      t.boolean :is_reached, null: false, default: false

      t.references :project, null: false, foreign_key: true

      t.timestamps
    end
  end
end
