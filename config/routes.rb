Rails.application.routes.draw do
  resources :enrollments
  resources :courses do
    resources :lessons, only: [:index, :show, :new, :create, :edit, :update, :destroy] do
      resource :completion, only: [:create, :destroy], controller: "lesson_completions"
    end
  end
  resource :session
  resources :passwords, param: :token

  get "up" => "rails/health#show", as: :rails_health_check

  root "courses#index"
end
