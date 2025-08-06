# frozen_string_literal: true

class Pet < ApplicationRecord
  self.inheritance_column = :type

  validates :owner_id, presence: true, numericality: { only_integer: true }
  validates :in_zone, inclusion: { in: [true, false] }
end
