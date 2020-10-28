module Api
  module V1
    class ApiBaseController < ApplicationController
      skip_before_action :verify_authenticity_token
      before_action :authorize

      private 
      
      def authorize
        unless request.headers['Authorization'] == ENV["MEDIA_SERVER_API_KEY"]
          render json: {success: false, message: 'not authorized'}, status: 401
          return
        end
      end
      
    end
  end
end    

