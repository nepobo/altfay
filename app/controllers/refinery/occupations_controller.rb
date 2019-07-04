class Refinery::OccupationsController < ApplicationController
  def show
    @occupation = Occupation.find_by_slug params[:slug]
    @tutors = @occupation.users.joins(:page).where("user_personal_pages.published IS TRUE")
  end 
end
