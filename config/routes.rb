Rails.application.routes.draw do
  devise_for :users
  root to: 'home#index'

  resources :recipes
  resources :ingredients

  # post 'households/:household_id/set_active' => 'households#set_active'
  # post 'households/:household_id/join' => 'households#join'
  # post 'households/:household_id/leave' => 'households#leave'
  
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
