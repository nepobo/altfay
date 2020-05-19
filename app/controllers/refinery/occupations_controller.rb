class Refinery::OccupationsController < ApplicationController
  def show
    @occupation = Occupation.find_by_slug params[:slug]
    @occupations = Occupation.includes(children: :users).ordered.root
    @tutors = User.with_occupation(@occupation)
    respond_to do |format|
      format.js
      format.html
    end  
  end 
end
