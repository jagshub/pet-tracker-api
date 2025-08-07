# frozen_string_literal: true

class Pet < ApplicationRecord
  self.inheritance_column = :type

  include Trackable
end
