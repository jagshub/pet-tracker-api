# frozen_string_literal: true

# db/migrate/xxxx_create_pets.rb
class CreatePets < ActiveRecord::Migration[7.1]
  def change
    create_table :pets do |t|
      t.string :type
      t.string :tracker_type
      t.integer :owner_id
      t.boolean :in_zone
      t.boolean :lost_tracker

      t.timestamps
    end
    add_index :pets, :type
    add_index :pets, :owner_id
    add_index :pets, :tracker_type
  end
end
