# frozen_string_literal: true

# spec/factories/pets.rb

FactoryBot.define do
  factory :pet do
    owner_id { Faker::Number.between(from: 1, to: 100) }
    in_zone { true }
  end

  factory :cat, parent: :pet, class: Cat do
    type { 'Cat' }

    tracker_type { 'small' }
    lost_tracker { false }
  end

  factory :dog, parent: :pet, class: Dog do
    type { 'Dog' }

    tracker_type { 'medium' }
    lost_tracker { nil }
  end
end
