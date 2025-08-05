# frozen_string_literal: true

module Api
  module V1
    class PetsController < ApplicationController
      def create
        pet_class_name = params.dig(:pet, :type)&.classify

        if Object.const_defined?(pet_class_name)
          pet_class = pet_class_name.constantize
          pet = pet_class.new(pet_params)

          if pet.save
            render json: { message: 'Pet data received successfully.' }, status: :created
          else
            render json: { errors: pet.errors }, status: :unprocessable_entity
          end
        else
          render json: { errors: 'Invalid pet type' }, status: :unprocessable_entity
        end
      end

      def index
        pets = Pet.all
        render json: pets
      end

      def outside_zone_summary
        summary = OutsideZoneSummaryService.call
        render json: summary
      end

      private

      def pet_params
        params.require(:pet).permit(:type, :tracker_type, :owner_id, :in_zone, :lost_tracker)
      end
    end
  end
end
