Rails.application.routes.draw do
  devise_for :users
  root to: 'home#index'

  get 'invites/index' => 'application#pending_invites'

  resources :ingredients
  resources :tags
  resources :measurement_types

  resources :recipes do
    collection do
      post :from_tags
    end
  end

  resources :schedules do
    collection do
      post :preview
    end
  end
  
  resources :households do
    member do
      post 'set_active'
      post 'join'
      post 'leave'
      delete 'leave_and_destroy'
    end

    resources :household_users do
      collection do
        post 'invite'
        delete 'kick'
      end
    end
  end
end
