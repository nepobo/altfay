class Market::OccupationsController < ApplicationController
  skip_before_action :ensure_user_logged_in
  skip_before_action :ensure_user_activated?

  def show
    @occupation = Occupation.friendly.find params[:id]
    redirect_to(tutors_path) && return unless @occupation
    @occupations = Occupation.includes(children: :users).ordered.root
    @tutors = User.with_role(:tutor).with_occupation(@occupation)
  end
        
end 