Rails.application.routes.draw do
  devise_for :users
  resources :authors
  resources :books
  resources :book_instances
  resources :users, only: [ :index, :show ]

  root "books#index"  # <- ganz wichtig für Startseite
end
