class BooksController < ApplicationController

    def reserve
        @book = Book.find(params[:id])
        @user = User.find_by(email: params[:email])

        return unprocessable_entity("User not found") if @user.nil?

        if @book && @book.available?
            @reservation = Reservation.new(book: @book, user: @user, reservation_date: Date.today, return_date: Date.today + 7.days)
            if @reservation.save
                @book.update(status: :reserved)
                render status: :ok, json: { message: "Book reserved successfully", reservation: @reservation.id }
            else
                return unprocessable_entity("Failed to reserve the book")
            end
        else
            return unprocessable_entity("The Book is already reserved")
        end 
        
    end

    def index
        @books = Book.limit(100).offset(params[:page].to_i * 100)
        render status: :ok, json: { books: @books }
    end

    def show
        @book = Book.find(params[:id])
        render status: :ok, json: { book: @book }
    end

    def reserved
        @book = Book.find(params[:id])
        @reservations = Reservation.where(book_id: @book.id)
        render status: :ok, json: { reserved: @reservations.any? }
    end

    private 

    def current_user
        @current_user ||= User.find_by(id: session[:user_id])
    end

    def unprocessable_entity(message)
        render status: :unprocessable_entity, json: { message: message }
    end

end
