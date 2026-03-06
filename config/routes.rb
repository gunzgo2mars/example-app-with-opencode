Rails.application.routes.draw do
  resources :todos

  get "day" => "todos#index", defaults: { view: "day" }
  get "week" => "todos#index", defaults: { view: "week" }
  get "month" => "todos#index", defaults: { view: "month" }

  root "todos#index", defaults: { view: "day" }

  get "up" => "rails/health#show", as: :rails_health_check
end
