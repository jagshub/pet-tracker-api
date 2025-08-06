# frozen_string_literal: true

# spec/models/pet_spec.rb
require 'rails_helper'

RSpec.describe Pet, type: :model do
  describe 'validations' do
    it 'is valid with valid attributes' do
      pet = build(:pet)
      expect(pet).to be_valid
    end

    it 'is invalid without an owner_id' do
      pet = build(:pet, owner_id: nil)
      expect(pet).to_not be_valid
      expect(pet.errors[:owner_id]).to include("can't be blank")
    end

    it 'is invalid if owner_id is not an integer' do
      pet = build(:pet, owner_id: 'abc')
      expect(pet).to_not be_valid
      expect(pet.errors[:owner_id]).to include('is not a number')
    end

    it 'is invalid if in_zone is nil' do
      pet = build(:pet, in_zone: nil)
      expect(pet).to_not be_valid
      expect(pet.errors[:in_zone]).to include('is not included in the list')
    end

    it 'is valid if in_zone is true' do
      pet = build(:pet, in_zone: true)
      expect(pet).to be_valid
    end

    it 'is valid if in_zone is false' do
      pet = build(:pet, in_zone: false)
      expect(pet).to be_valid
    end
  end

  describe 'Single Table Inheritance behavior' do
    it 'can be instantiated as a base Pet' do
      pet = create(:pet)
      expect(pet).to be_an_instance_of(Pet)
    end

    it 'can have subclasses' do
      cat = create(:cat)
      dog = create(:dog)

      expect(cat).to be_an_instance_of(Cat)
      expect(cat.type).to eq('Cat')
      expect(dog).to be_an_instance_of(Dog)
      expect(dog.type).to eq('Dog')
      expect(cat).to be_a(Pet)
      expect(dog).to be_a(Pet)
    end
  end
end
