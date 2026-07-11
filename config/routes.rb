Rails.application.routes.draw do
  root 'homes#top'
  get 'home/about', to: 'homes#about'

  resource :session, only: [:new, :create, :destroy]

  get 'users/sign_up', to: 'users#new', as: :new_user
  post 'users', to: 'users#create'

  resources :users, only: [:index, :show, :edit, :update]
  resources :books
  resources :books do
    resources :book_comments, only: [:create, :destroy]
    resource :favorite, only: [:create, :destroy]
  end
end