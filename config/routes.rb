# frozen_string_literal: true

require 'subdomain_route'

Rails.application.routes.draw do
  
  mount Ckeditor::Engine => '/ckeditor'
  
  # Redirect www to root
  constraints subdomain: 'www' do
    get ':any', to: redirect(subdomain: nil, path: '/%{any}'), any: /.*/
  end

  ActiveAdmin.routes(self)
  
  namespace :admin do 
    resources :users do 
      resources :meetings do 
        resources :recordings, only: :index
        resources :meeting_attendees
      end  
    end  
  end
  
  scope "(:locale)", locale: /#{I18n.available_locales.join("|")}/ do
    namespace :dashboard do
      get 'health_check', to: 'health_check/health_check#index'
      
      # Error routes.
      match '/404', to: 'errors#not_found', via: :all, as: :not_found_page
      match '/422', to: 'errors#unprocessable', via: :all
      match '/500', to: 'errors#internal_error', via: :all

      # Signup routes.
      get '/signup', to: 'registrations#new', as: :signup
      post '/signup', to: 'registrations#create', as: :create_user
      get '/login', to: 'sessions#new', as: :login
      get '/schools/login', to: 'school_sessions#new', 
                                as: :school_login
      get '/schools/:school_id/signup', to: 'school_registrations#new', 
                                        as: :school_signup
      post '/schools/:school_id/signup', to: 'school_registrations#create', 
                                         as: :create_school_user

      # Redirect to terms page
      match '/terms', to: 'users#terms', via: [:get, :post]
      
      get :reload_location, to: 'main#reload_location'
      
      # Password reset resources.
      resources :password_resets, only: [:index, :new, :create, :edit, :update] do 
        post :verify, as: :verify, on: :member
      end  

      # User resources.
      scope '/u' do
        post '/login', to: 'sessions#create', as: :create_session
        post '/schools/login', to: 'school_sessions#create', 
                                    as: :create_school_user_session
        
        # Log the user out of the session.
        get '/logout', to: 'sessions#destroy'
        get '/logout_all', to: 'sessions#destroy_all', as: :logout_all

        # Account management.
        get '/:user_uid/edit', to: 'users#edit', as: :edit_user
        patch '/:user_uid/edit', to: 'users#update', as: :update_user
        delete '/:user_uid', to: 'users#destroy', as: :delete_user
        patch '/:user_uid/update_time_zone', to: 'users#update_time_zone', 
                                             as: :update_user_time_zone
        patch '/:user_uid/change_interface', to: 'users#change_interface', 
                                             as: :change_user_interface
        patch '/update_language', to: 'users#update_language', 
                                  as: :update_user_language
              
        get '/:user_uid/account_activations', to: 'account_activations#new', 
                                              as: :account_activation
        post '/:user_uid/account_activations', to: 'account_activations#request_code', 
                                               as: :account_activation_request_code
        match '/:user_uid/account_activations/submit_code', to: 'account_activations#submit_code',
                                                            via: [:get, :post],  
                                                            as: :account_activation_submit_code
      end
      
      scope module: 'users' do
        get '/personal_page', to: 'personal_pages#edit', 
                              as: :edit_personal_page
        put '/personal_page', to: 'personal_pages#update', 
                              as: :update_personal_page 
        
        get '/schedule', to: 'schedule_items#index', as: :user_schedule
        post '/schedule', to: 'schedule_items#create'
        delete '/schedule', to: 'schedule_items#destroy'
        post '/schedule/set_lesson_duration', to: 'schedule_items#set_lesson_duration', 
                                              as: :set_user_lesson_duration
        get '/school_schedule', to: 'schedule_items#school_schedule', 
                                as: :school_schedule
        
        resources :documents, only: [:index, :edit, :update]
        resources :videos, only: [:index, :show, :edit, :update] do 
          resources :time_stamps
          put :retranscode, on: :member
          collection do 
            patch :sort
          end  
        end
        resources :files, only: [:index, :edit, :update, :destroy] do 
          collection do 
            patch :sort
          end
          member do 
            get :show_copy_dialog
            post :copy
            get :show_move_dialog
            post :move
            get :details
            get :show_share_dialog
            post :share
          end 
        end
        resources :shared_files, only: :index do 
          get 'tutor_files/:tutor_id', to: "shared_files#tutor_files", 
                                       as: :tutor_files,
                                       on: :collection 
        end
        resources :shared_folders, only: :show
        resources :folders do 
          collection do 
            patch :sort
          end
          member do
            get :details
            get :show_copy_dialog
            post :copy
            get :show_move_dialog
            post :move
            get :show_share_dialog
            post :share
          end
        end 
        resources :video_categories
        resources :document_categories
        resources :pupil_videos, only: [:index, :show]
        resources :pupil_documents, only: :index
        resources :articles do 
          member do 
            put :publish, as: :publish
            put :unpublish, as: :unpublish
          end  
        end
        resources :tutors, only: :index do 
          get :search, on: :collection
          post :subscribe, on: :member
        end
        resources :contacts do 
          member do 
            get :groups_list
            get :search_groups
            post :add_to_group
            post :delete_from_group
          end
        end  
        resources :files, only: :index 
        resources :conversations do
          collection do 
            get :select_contact
            post :create_direct_conversation
            post :create_support_conversation
            get :search
          end
          put :toggle_favorite, on: :member
          get :open_delete_modal, on: :member
          scope module: 'conversations' do 
            resources :participants, only: :destroy do 
              collection do 
                get  :candidates
                post :bulk_create
              end  
            end
            resources :groups, only: :destroy do 
              collection do 
                get  :candidates
                post :bulk_create
              end  
            end
            resources :message_attachments do 
              collection do 
                get :files
                post :add_files
              end  
            end  
          end  
        end
        resources :pupil_groups, only: [:index, :show] do
          get 'join_meeting', on: :member
          post 'join_meeting', on: :member
          scope module: 'pupil_groups' do
            resources :files, only: :index
            resources :folders, only: :show
          end  
        end  
        resources :groups do 
          scope module: 'groups' do
            resources :members, only: [:index, :destroy] do 
              collection do 
                post :bulk_create
                post :bulk_destroy
                match :import, via: [:get, :post]
                get :export
                get :get_applicants
              end  
            end
            resources :files, only: :index do 
              collection do
                get  :show_files_list
                get  :show_folders_list
                post :bulk_create
                post :bulk_destroy
              end
              member do 
                delete :destroy_file
                delete :destroy_folder
              end  
            end
            resources :documents, only: :index do 
              collection do
                get  :show_documents_list
                get  :show_categories_list
                post :bulk_create
                post :bulk_destroy
              end
              member do 
                delete :destroy_document
                delete :destroy_document_category
              end  
            end
            resources :videos, only: :index do 
              collection do
                get  :show_videos_list
                get  :show_categories_list
                post :bulk_create
                post :bulk_destroy
              end
              member do 
                delete :destroy_video
                delete :destroy_video_category
              end
            end
          end  
        end
        resources :pupil_homeworks, only: [:index, :show] do
          put :change_displaying_status, on: :collection
          scope module: "pupil_homeworks" do 
            resources :submissions do
              member do  
                get :show_tutor_comment
                get :open_description_modal
                put :update_description
                delete :destroy_attachment
              end  
            end  
          end   
        end
        get '/pupil_homeworks/subject/:subject_id', 
            to: 'pupil_homeworks#subject',
            as: :pupil_homeworks_subject
        resources :homework_groups do
          resources :homeworks do
            member do
              get :open_copy_modal
              post :copy
              get :open_destroy_confirm_modal
              delete :delete_from_group
            end
            scope module: "homeworks" do
              resources :submissions do
                get :show_tutor_comment, on: :member
                get :export, on: :collection
                get :user_submissions, on: :collection
                member do
                  get :open_accept_modal
                  get :open_reject_modal
                  get :open_comment_modal 
                  post :accept
                  post :reject
                  put :update_comment
                end
              end  
              resources :attachments, only: :destroy 
            end  
          end
        end 
        resources :notifications, only: :show  
      end
      
      resources :companies do 
        scope module: 'companies' do
          resources :subscriptions, only: [:index, :destroy, :create, :show]
          resources :employees, only: [:index, :show]
          resources :subjects
          resources :meetings, only: [:index, :show]
          resources :reports, only: [:index, :create] do
            post :export, on: :collection
          end
          resources :users
          resources :contacts do
            collection do 
              get :tutors
              get :pupils
            end
            get :show_pupil, on: :member   
            scope module: 'contacts' do 
              resources :subjects
              resources :assignments
            end   
          end  
          resources :groups do 
            scope module: 'groups' do  
              resources :members, only: [:index, :destroy] do 
                collection do 
                  post :bulk_create
                  post :bulk_destroy
                  get  :get_applicants
                end  
              end
              resources :subjects
              resources :meetings
            end
          end
        end  
      end  
      
      resources :invitations, only: [:show, :create] do 
        get :get_group_invitation_link, on: :collection
        member do 
          post :approve
          post :refuse
        end  
      end
      
      resources :instructions
      
      resources :potential_tutors, only: :create
      
      resources :meetings, param: :meeting_uid do
        member do
          post '/', to: 'meetings#join', as: :join
          patch '/', to: 'meetings#rename_recording', as: :rename_recording
          post 'start'
          get 'logout'
          post 'notify', as: :notify
          get 'export_attendees', as: :export_attendees
          get 'details', as: :details
          post :register
        end
      end 
          
      get '/recordings', to: 'recordings#index', as: :recordings
        
      post '/sms_confirmations/resend_code', to: "sms_confirmations#resend_code", as: :resend_code
          
      scope '/:meetingID' do
        scope '/:record_id' do
          get '/', to: 'recordings#edit', as: :edit_recording
          post '/', to: 'recordings#update_recording', as: :update_recording
          delete '/', to: 'recordings#delete_recording', as: :delete_recording
        end
      end
          
      root to: 'main#index', as: :root
    end
  end
  
  namespace :api, :defaults => {:format => :json} do
     namespace :v1 do
       resources :videos do
         member do 
           post :update_transcoding_status
           post :update_duration
         end 
       end
       resources :documents do
         member do 
           post :update_status
         end 
       end
       resources :notifications
       resources :files, only: [:index, :create] do 
         post :destroy_file, on: :collection
         post :create_conversation_file, on: :collection
         get :get_file_structure, on: :collection
       end 
       resources :group_files, only: [:index, :create]
       resources :homework_files, only: [:index, :create]
       resources :homework_submissions, only: [:create, :destroy] do
         post :add_attachment, on: :member
       end
       resources :conversation_messages, only: :index do
         collection do
           get :get_unread_messages
         end 
       end
       resources :settings do
         get :get_storage_limit, on: :collection
       end 
     end
  end
  
  mount Refinery::Core::Engine, at: Refinery::Core.mounted_path
  
  Refinery::Core::Engine.routes.draw do
    get 'occupations/:slug', to: 'occupations#show', as: 'refinery_occupation'
    get :tutors, to: 'tutors#index', as: 'refinery_tutors'
    get :agreement, to: 'static#agreement'
    get 'android-app', to: 'static#android_app'
    
    constraints(SubdomainRoute) do
      root to: 'personal_pages#index', as: "refinery_personal_page" 
      get "schedule", to: "personal_pages#schedule", as: "refinery_personal_page_schedule"
      get "articles", to: "personal_pages#articles", as: "refinery_personal_page_articles"
      get "articles/:slug", to: "personal_pages#article", as: "refinery_personal_page_article"
      get "documents", to: "personal_pages#documents", as: "refinery_personal_page_documents"
      get "videos", to: "personal_pages#videos", as: "refinery_personal_page_videos"
      get "videos/:id", to: "personal_pages#video", as: "refinery_personal_page_video"
      #get "contact", to: "personal_pages#contact", as: "refinery_personal_page_contact"
    end  
  end 
        
end
