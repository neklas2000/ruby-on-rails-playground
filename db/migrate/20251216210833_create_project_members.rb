class CreateProjectMembers < ActiveRecord::Migration[8.1]
  def change
    create_table :project_members do |t|
      t.string :role
      t.boolean :invite_pending, null: false, default: true

      t.references :user, null: false, foreign_key: true
      t.references :project, null: false, foreign_key: true

      t.timestamps
    end
  end
end
