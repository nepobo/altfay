class Dashboard::Users::Conversations::ParticipantsController < DashboardController
  before_action :find_conversation
  
  respond_to :html, :json, :xlsx
  
  def candidates
    @candidates = @conversation.candidates
    respond_modal_with @candidates
  end
  
  def bulk_create
    @chat.add_participants( id: @conversation.id, 
                            participant_ids: params[:user_ids] ) if params[:user_ids]
    redirect_to dashboard_conversation_path(@conversation)
  end
  
  def destroy
    @chat.remove_from_conversation( id: @conversation.id, 
                                    participant_id: params[:id] )
    redirect_to dashboard_conversation_path(@conversation)
  end  

  private 
  
  def find_conversation
    @chat = Chat::Base.new(owner: current_user)
    @conversation = @chat.find_conversation(id: params[:conversation_id])
  end
end
