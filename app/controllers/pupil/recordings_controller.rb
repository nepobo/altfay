# frozen_string_literal: true

class Pupil::RecordingsController < ApplicationController
  
  layout 'application_fullwidth'
  
  def index 
    @recordings = current_user.recordings
  end
                    
end
