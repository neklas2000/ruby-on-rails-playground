class CreateProjects < ActiveRecord::Migration[8.1]
  def change
    create_table :projects do |t|
      t.string :name, null: false, limit: 100
      t.date :official_start, null: false
      t.date :official_end, null: true, default: nil
      t.integer :report_interval, null: false, default: 7
      t.string :type, null: true, limit: 75, default: nil

      t.references :owner,
                   null: false,
                   foreign_key: { to_table: :users }

      t.timestamps
    end
  end
end
