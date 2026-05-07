class CreateBooks < ActiveRecord::Migration[8.0]
  def change
    create_table :books do |t|

      t.string :title, null: false
      t.string :author, null: false
      t.string :isbn, null: false
      t.string :publisher, null: false
      t.string :publication_date, null: false
      t.string :edition, null: false
      t.string :language, null: false
      t.string :description, null: false
      t.string :image_url, null: false
      t.integer :status, null: false, default: 0
      
      t.timestamps
    end
  end
end
