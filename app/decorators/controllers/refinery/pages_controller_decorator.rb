Refinery::PagesController.class_eval do

  #before_action :check_personal_page, only: :home

  protected

    #def find_personal_pages
    #  return unless @page.view_template == "trainers"
    #  @personal_pages = User::PersonalPage.all 
    #end

end
