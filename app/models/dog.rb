# frozen_string_literal: true

class Dog < Pet
  enum tracker_type: { small: 'small', medium: 'medium', big: 'big' }

  validates :tracker_type, inclusion: { in: tracker_types.keys }
  validates :lost_tracker, absence: true
end
