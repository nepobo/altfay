# frozen_string_literal: true

class Tutor::RecordingsController < ApplicationController
  before_action :find_meeting, only: [:update, :destroy]
  before_action :verify_meeting_ownership, only: [:update, :destroy]

  META_LISTED = "gl-listed"
    
  respond_to :html, :json
  
  layout 'application_nosidebar'
  
  def index 
    @recordings = current_user.authored_recordings
  end
    
  def update  
    meta = {
      "meta_#{META_LISTED}" => (params[:state] == "public"),
      "meta_name" => params[:name]
    }

    res = @meeting.update_recording(@recording_id, meta)

    if res[:updated] 
      flash[:success] = I18n.t("recording.successfully_updated")
    else 
      flash[:alert] = I18n.t("recording.unable_to_update")
    end         
      
    redirect_to tutor_recordings_path
  end

  def destroy
    @meeting.delete_recording(@recording_id)
    redirect_to tutor_recordings_path
  end

  private

  def find_meeting
    @recording_id = params[:id]
    @meeting = Meeting.find_by!(bbb_id: params[:meetingID])
  end

  def verify_meeting_ownership
    redirect_to tutor_recordings_path unless ( @meeting.owned_by?(current_user) ||
                                               current_user.admin? )
  end                                      
end
