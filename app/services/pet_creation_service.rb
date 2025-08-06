# frozen_string_literal: true

class PetCreationService
  def initialize(params)
    @params = params
  end

  def call
    pet_class = @params[:type].classify.constantize
    pet = pet_class.new(@params)

    if pet.save
      { pet: pet, success: true }
    else
      { errors: pet.errors, success: false }
    end
  rescue NameError
    { errors: 'Invalid pet type', success: false }
  rescue ArgumentError => e
    { errors: e.message, success: false }
  end
end
