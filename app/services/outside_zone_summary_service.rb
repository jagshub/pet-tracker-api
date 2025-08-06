# frozen_string_literal: true

class OutsideZoneSummaryService
  def self.call
    new.call
  end

  def call
    pets = Pet.where(in_zone: false)

    summary = pets.group_by(&:type).transform_values do |pets_by_type|
      pets_by_type.group_by(&:tracker_type).transform_values(&:count)
    end

    summary.transform_keys { |key| key.underscore.downcase }
  end
end
