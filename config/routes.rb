Rails.application.routes.draw do
  # Divisibility check endpoint
  post 'divisibility/check', to: 'divisibility#check'
end 
