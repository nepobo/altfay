# frozen_string_literal: true

class RecordingsController < ApplicationController
  before_action :find_meeting, only: [:update, :destroy]
  before_action :verify_meeting_ownership, only: [:update, :destroy]

  META_LISTED = "gl-listed"
    
  respond_to :html, :json
  
  def index 
    @recordings = current_user.all_recordings
  end
    
  def update 
    meta = {
      "meta_#{META_LISTED}" => (params[:state] == "public"),
      "meta_name" => params[:name]
    }

    res = @meeting.update_recording(@recording_id , meta)

    if res[:updated] 
      flash[:success] = t('updated')
    else 
      flash[:alert] = t('not_updated')
    end         
      
    redirect_to recordings_path
  end

  def destroy
    @meeting.delete_recording(params[:record_id])
    redirect_to recordings_path
  end

  private

  def find_meeting
    @recording_id = params[:id]
    @meeting = Meeting.find_by!(bbb_id: params[:meetingID])
  end

  def verify_meeting_ownership
    redirect_to recordings_path unless ( @meeting.owned_by?(current_user) ||
                                             current_user.admin? )
  end
end