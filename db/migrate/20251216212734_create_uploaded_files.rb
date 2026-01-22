class CreateUploadedFiles < ActiveRecord::Migration[8.1]
  def change
    create_table :uploaded_files do |t|
      t.string :name, null: false
      t.string :mime_type, null: false
      t.string :uri, null: false

      t.references :user, null: false, foreign_key: true

      t.timestamps
    end
  end
end
