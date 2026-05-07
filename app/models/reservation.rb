class Reservation < ApplicationRecord
    belongs_to :book
    belongs_to :user
   
    validates :reservation_date, presence: true
    validates :email_reserved_by, presence: true
    validates :book_id, presence: true
    validates :user_id, presence: true

    validates :book_id, uniqueness: { scope: :user_id }

    def email_reserved_by
        user.email
    end
end

