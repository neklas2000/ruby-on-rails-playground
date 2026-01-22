class CreateActivityConnections < ActiveRecord::Migration[8.1]
  def change
    create_table :activity_connections do |t|
      t.references :parent_activity,
                   null: false,
                   foreign_key: { to_table: :project_activities }
      t.references :child_activity,
                   null: false,
                   foreign_key: { to_table: :project_activities }
      t.string :connection_type

      t.timestamps
    end
  end
end
