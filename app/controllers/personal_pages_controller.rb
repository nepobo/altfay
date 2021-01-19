class PersonalPagesController < ApplicationController
  include ApplicationHelper
  
  skip_before_action :ensure_user_logged_in
  
  layout "application_fullwidth"
  
  before_action :check_page_present
  #before_action :check_page_published
  
  def index
    #if personal_page_company.present? && 
    #  (company_root_page = Refinery::Page.by_slug(personal_page_company.content_page_slug).first)
    #  page_url = company_root_page.url
    #  page_url[:only_path] = false if page_url.is_a?(Hash) 
    #  redirect_to(page_url) && return
    #end
    #render layout: determine_layout
  end  
  
  private
  
    def determine_layout
      @personal_page.company.present? ? "company" : "personal_page"
    end  
  
    def check_page_present
      redirect_to root_url(subdomain: false) unless personal_page.present?
    end  
  
    def check_page_published
      #allow to page owner view page even it is not published 
      return if current_user == personal_page.owner
      redirect_to root_url(subdomain: false) unless personal_page.published?
    end
end
