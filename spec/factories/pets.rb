# frozen_string_literal: true

FactoryBot.define do
  factory :pet do
    type { '' }
    tracker_type { 'MyString' }
    owner_id { 1 }
    in_zone { false }
    lost_tracker { false }
  end
end
