# frozen_string_literal: true

Rails.application.routes.draw do
  namespace :api do
    namespace :v1 do
      resources :pets, only: %i[create index] do
        collection do
          get :outside_zone_summary
        end
      end
    end
  end
end
