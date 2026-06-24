Rails.application.routes.draw do
  root 'homes#top'
  get 'home/about', to: 'homes#about'

  resource :session, only: [:new, :create, :destroy]

  get 'users/sign_up', to: 'users#new', as: :new_user
  post 'users', to: 'users#create'

  resources :users, only: [:index, :show, :edit, :update]
  resources :books
end