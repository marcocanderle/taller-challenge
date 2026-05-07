# frozen_string_literal: true

FactoryBot.define do
  factory :user do
    sequence(:name) { |n| "Reader #{n}" }
    sequence(:email) { |n| "reader#{n}@example.com" }
    password_digest { "digest" }
    role { "user" }
    status { "active" }
    address { "123 Main St" }
    phone { "111-2222" }
  end
end
