class CreateReservations < ActiveRecord::Migration[7.2]
  def change
    create_table :reservations do |t|
      t.references :book, null: false, foreign_key: true
      t.references :user, null: false, foreign_key: true
      t.date :reservation_date, null: false
      t.date :return_date, null: false


      t.timestamps
    end
  end
end
