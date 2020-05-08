class Refinery::OccupationsController < ApplicationController
  def show
    @occupation = Occupation.find_by_slug params[:slug]
    @occupations = Occupation.ordered.root
    @tutors = User.with_occupation(@occupation)
  end 
end
