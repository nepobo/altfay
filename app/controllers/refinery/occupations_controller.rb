class Refinery::OccupationsController < ApplicationController
  def show
    @occupation = Occupation.find_by_slug params[:slug]
    redirect_to(refinery.refinery_tutors_path) && return unless @occupation
    @occupations = Occupation.includes(children: :users).ordered.root
    #@occupations = Occupation.with_published_pages_for_locale(I18n.locale).ordered.root
    @tutors = User.with_occupation(@occupation)
    respond_to do |format|
      format.js
      format.html
    end  
  end 
end
