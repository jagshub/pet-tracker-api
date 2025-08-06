# frozen_string_literal: true

class Dog < Pet
  enum tracker_type: { small: 'small', medium: 'medium', big: 'big' }

  before_validation :set_lost_tracker_to_nil

  validates :tracker_type, inclusion: { in: tracker_types.keys }

  private

  def set_lost_tracker_to_nil
    self.lost_tracker = nil
  end
end
