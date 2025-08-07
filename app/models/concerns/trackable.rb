# frozen_string_literal: true

module Trackable
  extend ActiveSupport::Concern

  included do
    validates :owner_id, presence: true, numericality: { only_integer: true }
    validates :in_zone, inclusion: { in: [true, false] }
  end
end
