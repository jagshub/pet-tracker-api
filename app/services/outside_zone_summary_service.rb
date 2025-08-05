# frozen_string_literal: true

class OutsideZoneSummaryService
  def self.call
    Pet.where(in_zone: false)
       .group(:type, :tracker_type)
       .count
  end
end
