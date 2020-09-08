class Dashboard::Users::Conversations::GroupsController < DashboardController
  before_action :find_conversation
  
  respond_to :html, :json, :xlsx
  
  def candidates
    @groups = @conversation.candidate_groups
    respond_modal_with @groups
  end
  
  def bulk_create
    current_user.chat.add_groups( id: @conversation.id, 
                      group_ids: params[:group_ids] ) if params[:group_ids]
    redirect_to dashboard_conversation_path(@conversation)
  end
  
  def destroy
    current_user.chat.remove_group_from_conversation( id: @conversation.id, 
                                          group_id: params[:id] )
    redirect_to dashboard_conversation_path(@conversation)
  end  

  private 
  
  def find_conversation
    @conversation = current_user.chat.find_conversation(id: params[:conversation_id])
  end
end
