Rails.application.routes.draw do
  namespace :api do
    resources :invites, only: [ :index, :show, :create, :update ], param: :token
  end

  root "application#index"

  get "/*path", to: "application#index", constraints: ->(req) { !req.xhr? && req.format.html? }
end
