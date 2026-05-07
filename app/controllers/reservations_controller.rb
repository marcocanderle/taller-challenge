class ReservationsController < ApplicationController

    def reserve_book
        @book = Book.find(params[:id])
        @user = current_user

        unprocessable_entity if @book.nil? || @user.nil?

        if @book.available?
            @reservation = Reservation.new(book: @book, user: @user, reservation_date: Date.today, return_date: Date.today + 7.days)
            if @reservation.save
                render status: :ok, json: { message: "Book reserved successfully", reservation: @reservation.id }
            else
                unprocessable_entity
            end
        else
         render status: :unprocessable_entity, json: { message: "The Book is not available" }
        end
        
    end

    def unprocessable_entity
        render status: :unprocessable_entity, json: { message: "Failed to reserve the book" }
    end
end
