# frozen_string_literal: true

class RecordingsController < ApplicationController
  before_action :find_recording, except: :index
  before_action :verify_ownership, only: [:update, :destroy]

  META_LISTED = "gl-listed"
    
  respond_to :html, :json
  
  def index 
    base_scope = Meeting::Recording.available_for(current_user)
    @search = params[:search]
    @recordings = if @search.present?
      base_scope.with_name(@search)
    else
      base_scope.page(params[:page] || 1).per(12)
    end
  end
  
  def show
    render layout: 'recording'
  end 
  
  def edit
    respond_modal_with @recording
  end   
    
  def update
    if @recording.update(recording_params)
      flash[:success] = t('.updated')
    else 
      flash[:alert] = t('.not_updated')
    end         

    respond_modal_with @recording, location: redirect_back_url(fallback_url: recordings_path)
  end

  def destroy
    if @recording.can_be_destroyed?
      @used_in_courses = false
      @recording.destroy
    else    
      @courses = @recording.course_titles.join(', ')                
      @used_in_courses = true
    end
  end

  private

  def find_recording
    @recording = Meeting::Recording.find params[:id]
  end

  def verify_ownership
    redirect_to recordings_path unless @recording.owned_by?(current_user)
  end
  
  def recording_params
    params.require(:recording).permit(:name, :visibility, user_ids: [])
  end  
end