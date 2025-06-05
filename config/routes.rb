Rails.application.routes.draw do
  get "/families" => "family#index"
  post "/families" => "family#create"
  get "/families/:id" => "family#show"
  patch "/families/:id" => "family#update"
  delete "/families/:id" => "family#destroy"
end
