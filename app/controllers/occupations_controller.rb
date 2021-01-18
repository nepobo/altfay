class OccupationsController < ApplicationController

  layout 'application_fullwidth'

  def show
    @occupation = Occupation.friendly.find params[:id]
    redirect_to(tutors_path) && return unless @occupation
    @occupations = Occupation.includes(children: :users).ordered.root
    @tutors = User.with_occupation(@occupation)
  end
        
end 