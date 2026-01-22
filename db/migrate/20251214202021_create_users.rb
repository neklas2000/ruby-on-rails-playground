class CreateUsers < ActiveRecord::Migration[8.1]
  def change
    create_table :users do |t|
      t.string :academic_title, limit: 50, null: true, default: nil
      t.integer :matriculation_number, limit: 8, null: true, default: nil
      t.string :first_name, limit: 50, null: true, default: nil
      t.string :last_name, limit: 50, null: true, default: nil
      t.boolean :email_verified, null: false, default: false
      t.string :phone_number, null: true, default: nil

      ## Database authenticatable
      t.string :email, limit: 100, null: false, default: ""
      t.string :encrypted_password, null: false, default: ""

      ## Recoverable
      t.string   :reset_password_token
      t.datetime :reset_password_sent_at

      ## Rememberable
      t.datetime :remember_created_at

      t.timestamps
    end

    add_index :users, :email,                unique: true
    add_index :users, :reset_password_token, unique: true
  end
end
