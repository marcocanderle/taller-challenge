# frozen_string_literal: true

FactoryBot.define do
  factory :book do
    title { "Test Book" }
    author { "Test Author" }
    sequence(:isbn) { |n| format("978-%010d", n) }
    publisher { "Test Publisher" }
    publication_date { "2024" }
    edition { "1" }
    language { "en" }
    description { "A test book." }
    image_url { "https://example.com/cover.jpg" }
    status { :available }

    trait :reserved do
      status { :reserved }
    end
  end
end
