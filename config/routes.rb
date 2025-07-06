Rails.application.routes.draw do
  root "books#index"

  devise_for :users

  resources :authors, only: %i[index show new create edit update destroy]
  resources :books do
    collection do
      get :filter, to: "books#index"
    end
  end

  resources :book_instances do
    member do
      get    :lending
      patch  :lend
    end
    collection do
      get :filter, to: "book_instances#index"
    end
  end

  resources :users, only: %i[index show]
end
