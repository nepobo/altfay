Refinery::PagesController.class_eval do

  before_action :detect_company, only: :show

  protected

    def detect_company
      return unless @page
      slugs = [@page.slug, @page.parent&.slug].compact
      @current_company = Company.where(content_page_slug: slugs).first
    end
end
