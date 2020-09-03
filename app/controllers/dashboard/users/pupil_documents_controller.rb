class Dashboard::Users::PupilDocumentsController < DashboardController
  
  def index
    base_scope = User::Document.accessible_for(current_user)
    base_scope = base_scope.find_by_tutor(params[:tutor_id]) if params[:tutor_id].present? 
    base_scope = base_scope.find_by_category(params[:document_category_id]) if params[:document_category_id].present?
    base_scope = base_scope.search_by_title(params[:search]) if params[:search].present?
    per_page = params[:per_page].present? ? params[:per_page].to_i : 12
    @tutors = current_user.tutors
    @category = User::DocumentCategory.find_by_id params[:document_category_id]
    @categories = [] 
    @categories = User::DocumentCategory.
                    accessible_for(current_user, params[:tutor_id]) if params[:tutor_id].present?
    @documents = base_scope.ordered.page(params[:page]).per(per_page) 
  end
  
end
