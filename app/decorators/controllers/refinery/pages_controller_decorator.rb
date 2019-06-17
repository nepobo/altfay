Refinery::PagesController.class_eval do

  before_action :find_personal_pages, only: :show

  protected

    def find_personal_pages
      return unless @page.view_template == "trainers"
      @personal_pages = User::PersonalPage.all 
    end

end
