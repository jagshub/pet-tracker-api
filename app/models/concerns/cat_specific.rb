# frozen_string_literal: true

module CatSpecific
  extend ActiveSupport::Concern

  included do
    validates :lost_tracker, inclusion: { in: [true, false] }
  end
end
