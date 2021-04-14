ActiveAdmin.register_page 'Exceptions' do
  menu label: 'Exceptions'

  controller do
    layout 'active_admin'
    before_action :set_log, only: [:show, :destroy]
    
    def index
      @logs = ::ExceptionTrack::Log.order('id desc').page(params[:page]).per(15)
    end
    
    def show
    end
    
    def all
      ::ExceptionTrack::Log.where(id: params[:ids]).delete_all
      redirect_to admin_exceptions_path, notice: 'Exceptions were successfully removed.'
    end

    private
      # Use callbacks to share common setup or constraints between actions.
      def set_log
        @log = ::ExceptionTrack::Log.find(params[:id])
      end    
  end

end
