# frozen_string_literal: true

class Cat < Pet
  include CatSpecific

  enum tracker_type: { small: 'small', big: 'big' }

  validates :tracker_type, inclusion: { in: tracker_types.keys }
end
