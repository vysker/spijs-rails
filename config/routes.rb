Rails.application.routes.draw do
  devise_for :users
  root to: 'home#index'

  resources :recipes
  resources :ingredients
  resources :tags
  resources :measurement_types
  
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
