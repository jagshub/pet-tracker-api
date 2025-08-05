# frozen_string_literal: true

class Cat < Pet
  enum tracker_type: { small: 'small', big: 'big' }

  validates :tracker_type, inclusion: { in: tracker_types.keys }
  validates :lost_tracker, inclusion: { in: [true, false] }
end
