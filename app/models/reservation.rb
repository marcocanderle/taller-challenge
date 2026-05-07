class Reservation < ApplicationRecord
    belongs_to :book
    belongs_to :user
   
    validates :reservation_date, presence: true

    def reservation_user_email
        user.email
    end
end

