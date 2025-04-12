Rails.application.routes.draw do
  get '/search', to: 'search#index'
  get "search/index"
  get "up" => "rails/health#show", as: :rails_health_check
end
