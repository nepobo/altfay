class Dashboard::Users::PupilGroups::FilesController < DashboardController
  before_action :find_groups
  before_action :find_group
  before_action :find_categories
       
  def index
    @videos = find_videos
    @documents = find_documents
    @categories = init_categories
  end
    
  private
  
    def find_groups
      @groups = current_user.tutor_groups.ordered 
    end 
  
    def find_group
      @group = current_user.tutor_groups.find params[:pupil_group_id]
    end
    
    def find_categories
      @video_category = @group.video_categories_with_descendants
                              .find_by_id params[:video_category_id] if params.key?(:video_category_id)
      @document_category = @group.document_categories_with_descendants
                                 .find_by_id params[:document_category_id] if params.key?(:document_category_id)
    end
    
    def find_videos
      if @video_category.present? 
        @video_category.videos.ordered 
      else  
        @group.videos.ordered
      end  
    end
    
    def find_documents
      if @document_category.present? 
        @document_category.documents.ordered 
      else  
        @group.documents.ordered
      end  
    end
    
    def video_categories
      if @video_category.present? 
        @video_category.descendants.ordered.arrange
      else
        @group.video_categories.ordered.arrange  
      end  
    end
    
    def document_categories
      if @document_category.present? 
        @document_category.descendants.ordered.arrange
      else
        @group.document_categories.ordered.arrange  
      end  
    end
    
    def init_categories
      return [document_categories] if @document_category.present? 
      return [video_categories] if @video_category.present? 
      [video_categories, document_categories].sort_by { |cat| (cat.keys[0]&.title || "") }
    end  
end
