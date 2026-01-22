class CreateMilestoneEstimates < ActiveRecord::Migration[8.1]
  def change
    create_table :milestone_estimates do |t|
      t.date :report_date, null: false
      t.date :estimated_date, null: false

      t.references :milestone, null: false, foreign_key: { to_table: :project_milestones }

      t.timestamps
    end
  end
end
