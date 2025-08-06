# frozen_string_literal: true

module Api
  module V1
    class PetsController < ApplicationController
      before_action :set_pet, only: [:show]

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

      def show
        render json: @pet
      end

      def out_of_zone_stats
        summary = OutsideZoneSummaryService.call
        render json: summary
      end

      private

      def set_pet
        @pet = Pet.find(params[:id])
      end

      def pet_params
        params.require(:pet).permit(:type, :tracker_type, :owner_id, :in_zone, :lost_tracker)
      end
    end
  end
end
