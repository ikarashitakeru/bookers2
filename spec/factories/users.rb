FactoryBot.define do
  factory :user do
    sequence(:name) { |n| "testuser#{n}" }
    sequence(:email) { |n| "test#{n}@example.com" }

    password { "password" }
    password_confirmation { "password" }
    introduction { "hello" }
  end
end