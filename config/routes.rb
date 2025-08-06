# frozen_string_literal: true

Rails.application.routes.draw do
  namespace :api do
    namespace :v1 do
      resources :pets, only: %i[index show create] do
        collection do
          get :out_of_zone_stats
        end
      end
    end
  end
end
