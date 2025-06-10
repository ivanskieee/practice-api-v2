Rails.application.routes.draw do
  namespace :api do
    namespace :v1 do
      resources :authors
      resources :books
      resources :profiles
      resources :users
    end
  end
end
