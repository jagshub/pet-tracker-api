# frozen_string_literal: true

# spec/models/cat_spec.rb
require 'rails_helper'

RSpec.describe Cat, type: :model do
  describe 'inheritance' do
    it 'inherits from Pet' do
      expect(described_class).to be < Pet
    end

    it 'is an instance of Cat' do
      cat = create(:cat)
      expect(cat).to be_an_instance_of(Cat)
    end

    it 'is also a Pet' do
      cat = create(:cat)
      expect(cat).to be_a(Pet)
    end
  end

  describe 'validations' do
    it 'is valid with valid attributes' do
      cat = build(:cat)
      expect(cat).to be_valid
    end

    it 'is invalid without an owner_id' do
      cat = build(:cat, owner_id: nil)
      expect(cat).to_not be_valid
      expect(cat.errors[:owner_id]).to include("can't be blank")
    end

    it 'is invalid if in_zone is nil' do
      cat = build(:cat, in_zone: nil)
      expect(cat).to_not be_valid
      expect(cat.errors[:in_zone]).to include('is not included in the list')
    end

    describe 'tracker_type' do
      it 'is valid with a "small" tracker_type' do
        cat = build(:cat, tracker_type: 'small')
        expect(cat).to be_valid
      end

      it 'is valid with a "big" tracker_type' do
        cat = build(:cat, tracker_type: 'big')
        expect(cat).to be_valid
      end

      it 'is invalid with an unsupported tracker_type like "medium"' do
        expect { build(:cat, tracker_type: 'medium') }.to raise_error(ArgumentError)
      end

      it 'is invalid if tracker_type is nil' do
        cat = build(:cat, tracker_type: nil)
        expect(cat).to_not be_valid
        expect(cat.errors[:tracker_type]).to include('is not included in the list')
      end
    end

    describe 'lost_tracker' do
      it 'is valid when lost_tracker is true' do
        cat = build(:cat, lost_tracker: true)
        expect(cat).to be_valid
      end

      it 'is valid when lost_tracker is false' do
        cat = build(:cat, lost_tracker: false)
        expect(cat).to be_valid
      end

      it 'is invalid when lost_tracker is nil' do
        cat = build(:cat, lost_tracker: nil)
        expect(cat).to_not be_valid
        expect(cat.errors[:lost_tracker]).to include('is not included in the list')
      end
    end
  end

  describe 'tracker type enum' do
    it 'responds to methods for tracker_type' do
      cat = create(:cat, tracker_type: 'small')
      expect(cat.small?).to be true
      expect(cat.big?).to be false

      cat.tracker_type = 'big'
      expect(cat.big?).to be true
      expect(cat.small?).to be false
    end
  end
end
