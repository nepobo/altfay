class Refinery::TutorsController < ApplicationController
  def index
    @tutors = User::PersonalPage.published_for_locale(I18n.locale)
                                .map(&:owner)
    #@occupations = Occupation.includes(children: :users).ordered.root
    @occupations = Occupation.with_published_pages_for_locale(I18n.locale).ordered.root
  end

end
