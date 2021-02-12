# frozen_string_literal: true

class Pupil::RecordingsController < ApplicationController
  
  layout 'application_nosidebar'
  
  def index 
    @recordings = current_user.recordings
  end
                    
end
