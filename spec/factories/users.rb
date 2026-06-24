FactoryBot.define do
  factory :user do
    sequence(:name) { |n| "testuser#{n}" }
    sequence(:email_address) { |n| "test#{n}@example.com" }

    password { "password" }
    password_confirmation { "password" }
    sequence(:introduction) { |n| "hello#{n}" }

    after(:build) do |user|
      user.profile_image.attach(
        io: File.open(Rails.root.join("app/assets/images/sample-author1.jpg")),
        filename: "sample-author1.jpg",
        content_type: "image/jpeg"
      )
    end
  end
end