class CreateTokenPairs < ActiveRecord::Migration[8.1]
  def change
    create_table :token_pairs do |t|
      t.string :access_token, null: true, default: nil
      t.datetime :access_token_expiration_date, null: true, default: nil
      t.string :refresh_token, null: true, default: nil
      t.datetime :refresh_token_expiration_date, null: true, default: nil

      t.references :user,
                   null: false,
                   foreign_key: true,
                   index: { unique: true }

      t.timestamps
    end
  end
end
