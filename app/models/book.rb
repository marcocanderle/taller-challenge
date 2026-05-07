class Book < ApplicationRecord
    has_many :reservations

    # the book is available if there are no reservations for it
    def available?
        reservations.empty?
    end

end
