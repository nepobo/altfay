# frozen_string_literal: true

class Pupil::RecordingsController < ApplicationController
  
  def index 
    @recordings = current_user.recordings
  end
                    
end
