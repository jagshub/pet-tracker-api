# frozen_string_literal: true

class PetSerializer < ActiveModel::Serializer
  attributes :id, :type, :tracker_type, :owner_id, :in_zone, :lost_tracker, :pet_species

  def pet_species
    object.type.downcase if object.type
  end
end
