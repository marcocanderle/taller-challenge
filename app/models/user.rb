class User < ApplicationRecord
    has_many :reservations

    validates :email, presence: true, uniqueness: true
    validates :name, presence: true

end
