class Refinery::PersonalPagesController < ApplicationController
  include ApplicationHelper
  layout "personal_page"
  
  before_action :check_page_present
  #before_action :check_page_published
  
  def index
    if personal_page_company.present? && 
      (company_root_page = Refinery::Page.by_slug(personal_page_company.content_page_slug).first)
      page_url = company_root_page.url
      page_url[:only_path] = false if page_url.is_a?(Hash) 
      redirect_to(page_url) && return
    end
    render layout: determine_layout
  end  
  
  def contact
  end
  
  def articles
    @articles = personal_page.owner.articles.published.ordered
  end
  
  def article
    @article = personal_page.owner.articles.find_by_slug params[:slug]
  end  
  
  def documents
    @documents = personal_page.owner.documents.free
  end
  
  def videos
    @videos = personal_page.owner.videos.free.ready_for_sharing
  end
  
  def video
    @video = personal_page.owner.videos.free.ready_for_sharing.find_by_id params[:id]
    unless @video 
      flash[:alert] = I18n.t("video.errors.unable_to_find_video")
      redirect_to refinery_personal_page_videos_path
      return
    end
    @time_stamp = @video.time_stamps.find_by_id(params[:ts]) if params.key?(:ts)
    @url = @time_stamp.present? ? @time_stamp.url : @video.url
  end  
  
  def schedule
    @schedule_items = find_schedule_items
  end
  
  private
  
    def determine_layout
      @personal_page.company.present? ? "company" : "personal_page"
    end  
  
    def check_page_present
      redirect_to refinery.root_url(subdomain: false) unless personal_page.present?
    end  
  
    def check_page_published
      #allow to page owner view page even it is not published 
      return if current_user == personal_page.owner
      redirect_to refinery.root_url(subdomain: false) unless personal_page.published?
    end  
  
    def find_schedule_items
      start_date = params[:start_date].present? ? 
                    Date.parse(params[:start_date]) :
                    Date.current.beginning_of_week
      end_date = start_date + 7.days               
      personal_page.owner.schedule_items.for_period(start_date, end_date)
    end
end
