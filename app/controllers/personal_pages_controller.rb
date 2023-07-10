class PersonalPagesController < ApplicationController
  include ApplicationHelper
  
  skip_before_action :ensure_user_logged_in
  
  before_action :check_page_present
  before_action :check_page_published
  
  def index
    if @personal_page.company &&
       ['nf', 'noosferazdrava'].include?(@personal_page.company.subdomain)
       render layout: 'landing'
       return
    end   
  end  
  
  private
  
  def check_page_present
    redirect_to root_url(subdomain: false) unless personal_page.present?
  end  
  
  def check_page_published
    #allow to page owner view page even it is not published 
    return if current_user == personal_page.owner
    redirect_to root_url(subdomain: false) unless @personal_page.company || personal_page.published?
  end
end
