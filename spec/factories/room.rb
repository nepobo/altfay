# frozen_string_literal: true

FactoryBot.define do
  factory :room do
    name { Faker::Pokemon.name }
    owner { create(:user) }
  end
end
