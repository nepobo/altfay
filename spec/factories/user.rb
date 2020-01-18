# frozen_string_literal: true

FactoryBot.define do
  factory :user do
    username { Faker::Internet.user_name }
    first_name { Faker::Name.first_name }
    last_name { Faker::Name.last_name }
    email { Faker::Internet.email }
    email_verified { true }
    provider { %w(google twitter).sample }
    uid { rand(10**8) }
    phone { Faker::PhoneNumber.cell_phone }
    password { '123456' }
    accepted_terms { true }
    activated_at { Time.zone.now }
  end
end
