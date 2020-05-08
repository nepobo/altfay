class Refinery::TutorsController < ApplicationController
  def index
    @tutors = User::PersonalPage.published_for_locale(I18n.locale)
                                .map(&:owner)  
    @occupations = Occupation.ordered.root
  end

end
