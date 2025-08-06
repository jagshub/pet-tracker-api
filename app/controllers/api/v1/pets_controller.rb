# frozen_string_literal: true

module Api
  module V1
    class PetsController < ApplicationController
      def create
        result = PetCreationService.new(pet_params).call

        if result[:success]
          render json: result[:pet], status: :created
        else
          render json: { errors: result[:errors] }, status: :unprocessable_entity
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
