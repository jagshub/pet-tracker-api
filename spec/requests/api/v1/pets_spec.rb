# frozen_string_literal: true

require 'rails_helper'

RSpec.describe 'Api::V1::Pets', type: :request do
  let(:valid_cat_params) { { pet: attributes_for(:cat) } }
  let(:valid_dog_params) { { pet: attributes_for(:dog) } }
  let(:invalid_pet_params) { { pet: { type: 'Cat' } } }

  describe 'POST /api/v1/pets' do
    context 'with valid parameters for a Cat' do
      it 'creates a new Cat' do
        expect do
          post api_v1_pets_path, params: valid_cat_params, as: :json
        end.to change(Pet, :count).by(1)

        expect(response).to have_http_status(:created)
        expect(Pet.last.type).to eq('Cat')
        expect(Pet.last.class).to eq(Cat)
      end
    end

    context 'with valid parameters for a Dog' do
      it 'creates a new Dog' do
        expect do
          post api_v1_pets_path, params: valid_dog_params, as: :json
        end.to change(Pet, :count).by(1)

        expect(response).to have_http_status(:created)
        expect(Pet.last.type).to eq('Dog')
        expect(Pet.last.class).to eq(Dog)
      end
    end
  end

  describe 'POST /api/v1/pets with invalid parameters' do
    context 'with missing attributes' do
      it 'does not create a pet and returns a 422 status' do
        expect do
          post api_v1_pets_path, params: invalid_pet_params, as: :json
        end.not_to change(Pet, :count)

        expect(response).to have_http_status(:unprocessable_entity)
        expect(json_body['errors']['owner_id']).to include("can't be blank")
      end
    end

    context 'with an unknown type' do
      let(:invalid_type_params) { { pet: { type: 'Horse', owner_id: 123 } } }

      it 'does not create a pet and returns a 422 status' do
        expect do
          post api_v1_pets_path, params: invalid_type_params, as: :json
        end.not_to change(Pet, :count)

        expect(response).to have_http_status(:unprocessable_entity)
        expect(json_body['errors']).to include('Invalid pet type')
      end
    end
  end

  describe 'GET pet with valid Id' do
    let!(:cat) { create(:cat) }
    let!(:dog) { create(:dog) }

    it 'returns a Cat instance for a Cat ID' do
      get api_v1_pet_path(cat), as: :json

      expect(response).to have_http_status(:ok)
      expect(json_body['id']).to eq(cat.id)
      expect(json_body['type']).to eq('Cat')
      expect(json_body['pet_species']).to eq('cat')
    end

    it 'returns a Dog instance for a Dog ID' do
      get api_v1_pet_path(dog), as: :json

      expect(response).to have_http_status(:ok)
      expect(json_body['id']).to eq(dog.id)
      expect(json_body['type']).to eq('Dog')
      expect(json_body['pet_species']).to eq('dog')
    end
  end

  describe 'GET pet with invalid ID' do
    it 'returns a 404 Not Found' do
      get api_v1_pet_path(9999), as: :json
      expect(response).to have_http_status(:not_found)
    end
  end

  describe 'GET /api/v1/pets/out_of_zone_stats' do
    context 'when pets are out of the zone' do
      before do
        create(:cat, in_zone: false, tracker_type: 'small')
        create(:cat, in_zone: false, tracker_type: 'small')
        create(:cat, in_zone: false, tracker_type: 'big')
        create(:dog, in_zone: false, tracker_type: 'medium')
        create(:dog, in_zone: true, tracker_type: 'big')
      end

      it 'returns the correct count of pets out of zone, grouped by type and tracker' do
        get out_of_zone_stats_api_v1_pets_path, as: :json

        expected_response = {
          'cat' => {
            'small' => 2,
            'big' => 1
          },
          'dog' => {
            'medium' => 1
          }
        }

        expect(response).to have_http_status(:ok)
        expect(json_body).to eq(expected_response)
      end
    end

    context 'when all pets are in the zone' do
      before do
        create(:cat, in_zone: true)
        create(:dog, in_zone: true)
      end

      it 'returns an empty hash' do
        get out_of_zone_stats_api_v1_pets_path, as: :json
        expect(response).to have_http_status(:ok)
        expect(json_body).to eq({})
      end
    end

    context 'when there are no pets in the database' do
      it 'returns an empty hash' do
        get out_of_zone_stats_api_v1_pets_path, as: :json
        expect(response).to have_http_status(:ok)
        expect(json_body).to eq({})
      end
    end
  end
end

def json_body
  JSON.parse(response.body)
end
