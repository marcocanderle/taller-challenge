class CreateUsers < ActiveRecord::Migration[7.2]
  def change
    create_table :users do |t|  
      t.string :name, null: false
      t.string :email, null: false
      t.string :password_digest, null: false
      t.string :role, null: false
      t.string :status, null: false
      t.string :address, null: false
      t.string :phone, null: false
      
      t.timestamps
    end
  end
end
