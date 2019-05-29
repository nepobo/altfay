# frozen_string_literal: true

Rails.application.routes.draw do
  # This line mounts Refinery's routes at the root of your application.
  # This means, any requests to the root URL of your application will go to Refinery::PagesController#home.
  # If you would like to change where this extension is mounted, simply change the
  # configuration option `mounted_path` to something different in config/initializers/refinery/core.rb
  #
  # We ask that you don't use the :as option here, as Refinery relies on it being the default of "refinery"
  mount Refinery::Core::Engine, at: Refinery::Core.mounted_path

  ActiveAdmin.routes(self)
  
  namespace :admin do 
    resources :users do 
      resources :rooms do 
        resources :recordings, only: :index
      end  
    end  
  end
  
  namespace :dashboard do
    get 'health_check', to: 'health_check/health_check#index'
    
    # Error routes.
    match '/404', to: 'errors#not_found', via: :all
    match '/422', to: 'errors#unprocessable', via: :all
    match '/500', to: 'errors#internal_error', via: :all

    # Signup routes.
    get '/signup', to: 'users#new', as: :signup
    get '/login', to: 'sessions#new', as: :login
    post '/signup', to: 'users#create', as: :create_user

    # Redirect to terms page
    match '/terms', to: 'users#terms', via: [:get, :post]

    # Password reset resources.
    resources :password_resets, only: [:new, :create, :edit, :update]

    # User resources.
    scope '/u' do
      # Handles login of greenlight provider accounts.
      post '/login', to: 'sessions#create', as: :create_session

      # Log the user out of the session.
      get '/logout', to: 'sessions#destroy'

      # Account management.
      get '/:user_uid/edit', to: 'users#edit', as: :edit_user
      patch '/:user_uid/edit', to: 'users#update', as: :update_user
      delete '/:user_uid', to: 'users#destroy', as: :delete_user

      # All user recordings
      get '/:user_uid/recordings', to: 'users#recordings', as: :get_user_recordings
      
      get '/:user_uid/account_activations', to: 'account_activations#new', as: :account_activation
      post '/:user_uid/account_activations', to: 'account_activations#request_code', 
                                             as: :account_activation_request_code
      match '/:user_uid/account_activations/submit_code', to: 'account_activations#submit_code', 
                                                          via: [:get, :post],
                                                          as: :account_activation_submit_code
      get '/:user_uid/schedule', to: 'schedule_items#index', as: :user_schedule
      post '/:user_uid/schedule', to: 'schedule_items#create'
      delete '/:user_uid/schedule', to: 'schedule_items#destroy'
      
      get '/:user_uid/pages', to: 'pages#index', as: :user_pages                                         
    end

    # Handles Omniauth authentication.
    match '/auth/:provider/callback', to: 'sessions#omniauth', via: [:get, :post], as: :omniauth_session
    get '/auth/failure', to: 'sessions#omniauth_fail'

    # Room resources.
    resources :rooms, only: [:index, :create, :show, :destroy, :new], param: :room_uid do
      member do
        post '/', to: 'rooms#join', as: :join
        patch '/', to: 'rooms#update', as: :update
        post 'update_settings'
        post 'start'
        get 'logout'
      end
    end  
    
    # Extended room routes.
    #scope '/:room_uid' do
    #  post '/', to: 'rooms#join'
    #  patch '/', to: 'rooms#update', as: :update_room
    #  post '/update_settings', to: 'rooms#update_settings'
    #  post '/start', to: 'rooms#start', as: :start_room
    #  get '/logout', to: 'rooms#logout', as: :logout_room
    #end

    # Recording operations routes
    scope '/:meetingID' do
      # Manage recordings
      scope '/:record_id' do
        post '/', to: 'recordings#update_recording', as: :update_recording
        delete '/', to: 'recordings#delete_recording', as: :delete_recording
      end
    end
    
    root to: 'main#index'
  end
  
  #scope module: 'frontend' do
  #  root to: 'dashboard/main#index'
  #end
    
end
