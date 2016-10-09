Rails.application.routes.draw do
  devise_for :users
  root to: 'home#index'

  resources :ingredients
  resources :tags
  resources :measurement_types

  post 'schedules/preview', controller: 'schedules#preview'

  resources :recipes do
    collection do
      post :from_tags
    end
  end

  resources :schedules do
    member do
      # post 'preview'
    end
  end
  
  resources :households do
    member do
      post 'set_active'
      post 'join'
      post 'leave'
      delete 'leave_and_destroy'
    end

    # resources :household_users
  end
end
