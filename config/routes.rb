# frozen_string_literal: true

require 'subdomain_route'

Rails.application.routes.draw do
  
  mount Ckeditor::Engine => '/ckeditor'
    
  # Redirect www to root
  constraints subdomain: 'www' do
    get ':any', to: redirect(subdomain: nil, path: '/%{any}'), any: /.*/
  end
  
  constraints(SubdomainRoute) do
    scope "(:locale)", locale: /#{I18n.available_locales.join("|")}/ do
      #get "/ru", to: 'personal_pages#index'
      root to: 'personal_pages#index', as: :personal_page_root
    end
  end 

  ActiveAdmin.routes(self)
  
  namespace :admin do 
    resources :users do 
      resources :meetings do 
        resources :recordings, only: :index
        resources :meeting_attendees
      end  
    end
    resources :exceptions, only: [:index, :show] do 
      delete :all, on: :collection
    end    
  end
  
  scope "(:locale)", locale: /#{I18n.available_locales.join("|")}/ do
    #get 'health_check', to: 'health_check/health_check#index'
    
    # Error routes.
    match '/404', to: 'errors#not_found', via: :all, as: :not_found_page
    match '/422', to: 'errors#unprocessable', via: :all
    match '/500', to: 'errors#internal_error', via: :all

    # Signup routes.
    get '/signup', to: 'registrations#new', as: :signup
    post '/signup', to: 'registrations#create', as: :create_user
    get '/login', to: 'sessions#new', as: :login
    get '/dashboard/login', to: 'sessions#new'
    get '/schools/login', to: 'school_sessions#new', 
                              as: :school_login
    get '/schools/:school_id/signup', to: 'school_registrations#new', 
                                      as: :school_signup
    post '/schools/:school_id/signup', to: 'school_registrations#create', 
                                       as: :create_school_user
  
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
    
    scope module: 'market' do
      resources :tutors, only: :index do 
        post :subscribe, on: :member
      end
      
      resources :occupations, only: :show
            
      resources :courses, only: :index 
      get 'courses/:category_id', 
          to: 'courses#category',
          as: :courses_category
      get 'courses/:category_id/:id', 
          to: 'courses#show',
          as: :course
        
      resources :orders, only: [:show, :create] do 
        post :process_payment, on: :member
        get :complete, on: :member
        post :create_free, on: :collection
      end
      
      resources :search, only: :index, as: :market_search 
    end
    
    namespace :pupil do 
      resources :tutors, only: [:index, :destroy] do 
        get :open_unsubscribe_modal, on: :member
      end
      
      resources :shared_files, only: :index do 
        get 'tutor_files/:tutor_id', to: "shared_files#tutor_files", 
                                     as: :tutor_files,
                                     on: :collection 
      end
      
      resources :shared_folders, only: :show
            
      resources :homeworks, only: [:index, :show] do
        put :change_displaying_status, on: :collection
        scope module: "homeworks" do 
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
      get 'homeworks/subject/:subject_id', 
          to: 'homeworks#subject',
          as: :homeworks_subject
          
      resources :videos, only: :show
                  
      resources :courses, only: [:index, :show]
      get 'courses/:id/lecture/:lection_id', 
          to: 'courses#lecture',
          as: :course_lection
          
      resources :transformation_courses, only: :show do
        get :intro, on: :member
        get :survey_form, on: :member
        post :submit_survey, on: :member
        get :book, on: :member
        get :tasks, on: :member
        post :complete_task, on: :member
      end 
    end
    
    namespace :tutor do 
      resources :contacts do 
        member do 
          get :groups_list
          get :search_groups
          post :add_to_group
          post :delete_from_group
          get :details
        end
      end
      
      resources :groups do 
        scope module: 'groups' do
          resources :members, only: [:index, :show, :destroy] do 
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
          resources :courses, only: [:index, :destroy] do 
            collection do
              post :bulk_create
              post :bulk_destroy
            end
          end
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
          post :convert_to_course
        end
      end
      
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
      
      resources :videos, only: :show do 
        resources :time_stamps
        put :retranscode, on: :member 
      end
      
      resources :events, only: :index
      
      resources :courses do 
        get :preview, on: :member
        get :export_users, on: :member
        scope module: 'courses' do
          resources :surveys do
            get :report, on: :member
            get :export_answers, on: :member
          end  
        end
      end  
      get '/courses/:id/curriculum', 
          to: 'courses#show', 
          as: :course_curriculum
      get '/courses/:id/price', 
          to: 'courses#show', 
          as: :course_price
      get '/courses/:id/publication', 
          to: 'courses#show', 
          as: :course_publication
      get '/courses/:id/users', 
          to: 'courses#show', 
          as: :course_users    
      get 'courses/:course_slug/lecture/:lection_id', 
          to: 'courses#lecture',
          as: :course_lection
       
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
      
      resources :articles do 
        member do 
          put :publish, as: :publish
          put :unpublish, as: :unpublish
        end  
      end
       
      resources :notifications, only: :show  
    end
    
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
    
    resources :organizations do 
      get :employees
      get :events
    end 
    
    resources :companies do 
      scope module: 'companies' do
        resources :clients, only: [:index, :destroy, :create, :show]
        resources :employees, only: [:index, :show]
        resources :subjects
        resources :meetings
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
    
    resources :inquiries, only: :create
    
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
        get :delete_modal
      end
      get :search, on: :collection
    end
    
    #redirect for old meetings path
    get 'dashboard/meetings/:meeting_uid', to: 'meetings#show'
    
    resources :recordings
          
    post '/sms_confirmations/resend_code', to: "sms_confirmations#resend_code", as: :resend_code
        
    get :agreement, to: 'static#agreement'
    get 'android-app', to: 'static#android_app'
    match '/terms', to: 'users#terms', via: [:get, :post]
    get 'data-policy', to: 'static#data_policy'
    get :reload_location, to: 'static#reload_location'
    get :schools, to: 'static#schools'
    get :contacts, to: 'inquiries#new'
    
    root to: 'static#index', as: :root
  end
  
  namespace :api, defaults: {format: :json} do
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
       
       resources :transformation_course_books, only: [] do
         member do 
           post :update_status
           get :get_status
         end
       end 
       
       resources :notifications
       
       resources :files, only: [:index, :create, :show] do 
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
       
       resources :settings, only: :index do
         get :get_storage_limit, on: :collection
       end 
       
       resources :courses do
         scope module: 'courses' do   
           resources :sections do
             put :sort, on: :collection    
             resources :lections do 
               member do 
                 put :add_content
                 put :add_resources
                 put :add_link
                 delete :remove_resource
                 delete :remove_link
               end 
               put :sort, on: :collection
             end 
           end
           resources :lection_trackers, only: [:index, :create] do 
             put :complete_lection, on: :collection
           end
           resources :licenses, only: :index
         end
       end
       
       resources :surveys, only: [:index, :show, :update, :destroy] do
         scope module: 'surveys' do   
           resources :questions do
             put :sort, on: :collection
           end
           resources :answers, only: [:index, :create] do
             get :user_answers, on: :collection
           end 
         end    
       end
       
       resources :recordings, only: :index
       
       resources :firebase_registrations, only: :create
     end
  end
        
  #constraints(SubdomainRoute) do
  #  get "/ru", to: 'personal_pages#index'
  #end  
          
end
