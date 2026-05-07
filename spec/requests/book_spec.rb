# frozen_string_literal: true

require "rails_helper"

RSpec.describe "Books", type: :request do
  BROWSER_USER_AGENT =
    "Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36"

  def post_reserve(book_id, email:)
    post(
      reserve_book_path(book_id),
      params: { email: email },
      headers: { "User-Agent" => BROWSER_USER_AGENT },
      as: :json
    )
  end

  describe "POST /books/:id/reserve" do
    context "when no user exists for the given email" do
      let!(:book) { create(:book) }

      it "returns 422 and a user not found message" do
        post_reserve(book.id, email: "missing@example.com")

        expect(response).to have_http_status(:unprocessable_entity)
        expect(JSON.parse(response.body)).to eq("message" => "User not found")
      end
    end

    context "when the book is not available" do
      let!(:book) { create(:book, :reserved) }
      let!(:user) { create(:user) }

      it "returns 422 and a already reserved message" do
        post_reserve(book.id, email: user.email)

        expect(response).to have_http_status(:unprocessable_entity)
        expect(JSON.parse(response.body)).to eq("message" => "The Book is already reserved")
      end
    end

    context "when the reservation is created successfully" do
      let!(:book) { create(:book) }
      let!(:user) { create(:user) }

      it "returns 200 with success message and reservation id" do
        expect do
          post_reserve(book.id, email: user.email)
        end.to change(Reservation, :count).by(1)

        expect(response).to have_http_status(:ok)
        body = JSON.parse(response.body)
        expect(body["message"]).to eq("Book reserved successfully")
        expect(body["reservation"]).to eq(Reservation.last.id)
        expect(book.reload).to be_reserved
      end
    end

    context "when the reservation cannot be persisted" do
      let!(:book) { create(:book) }
      let!(:user) { create(:user) }
      let!(:prior_reservation) do
        Reservation.create!(
          book: book,
          user: user,
          reservation_date: Date.current,
          return_date: Date.current + 7.days
        )
      end

      it "returns 422 with failed to reserve message" do
        expect(book.reload).to be_available

        post_reserve(book.id, email: user.email)

        expect(response).to have_http_status(:unprocessable_entity)
        expect(JSON.parse(response.body)).to eq("message" => "Failed to reserve the book")
      end
    end
  end
end
