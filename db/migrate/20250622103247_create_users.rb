class CreateUsers < ActiveRecord::Migration[8.0]
  def change
    create_table :users do |t|
      t.string :family_name
      t.string :given_name
      t.text :address
      t.boolean :blocked
      t.text :remarks
      t.boolean :is_admin

      t.timestamps
    end
  end
end
