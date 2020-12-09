class Dashboard::InstructionsController < DashboardController
  before_action :find_instructions
  before_action :find_instruction, only: [:show, :edit, :update, :destroy]
    
  respond_to :html, :json, :xlsx
  
  def index
    @instructions = @instructions.with_title(params[:search]) if params.key?(:search)
    @instruction = @instructions.first
  end
  
  def new
    @instruction = Instruction.new
    authorize @instruction
    respond_modal_with @instruction
  end
  
  def edit
    authorize @instruction
    respond_modal_with @instruction
  end
  
  def show
    respond_to do |format|
      format.html { redirect_to dashboard_instructions_path }
      format.js
    end 
  end  
  
  def create
    @instruction= Instruction.new(instruction_params)
    authorize @instruction
    
    if @instruction.save
      flash[:success] = I18n.t("instruction.created")
    else
      flash.now[:alert] = I18n.t("instruction.not_created")
    end
    respond_modal_with @instruction, location: dashboard_instruction_path(@instruction)    
  end
  
  def update
    authorize @instruction
    if @instruction.update_attributes(instruction_params)
      flash[:success] = I18n.t("instruction.updated")
    else
      flash.now[:alert] = I18n.t("instruction.not_updated")
    end
    respond_modal_with @instruction, location: dashboard_instruction_path(@instruction)
  end  
  
  def destroy
    authorize @instruction
    @instruction.destroy
    redirect_to dashboard_instructions_path
  end
         
  private
    
    def find_instructions
      base_scope = Instruction.includes(:roles)
      @instructions = if current_user.admin? 
        @role_id = params[:role_id]
        if @role_id.present? 
          base_scope.with_roles(role_ids: [@role_id]).ordered
        else
          base_scope.ordered
        end    
      else
         base_scope.with_roles(role_ids: current_user.role_ids).ordered
      end    
    end  
  
    def find_instruction
      @instruction = @instructions.find params[:id]
    end  

    def instruction_params
      params.require(:instruction).permit(:title, :video_uid, :body, role_ids: [])
    end

end
