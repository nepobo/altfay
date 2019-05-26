class ScheduleItemsController < ApplicationController
  
  def index
    @schedule_items = current_user.schedule_items.all
  end
  
  def create
    #@product = Product.new(params[:product])
    respond_to do |format|
      #if @product.save
        #format.html { redirect_to @product, notice: "Save process completed!" }
        #format.json { render json: @product, status: :created, location: @product }
        format.json { render json: {result: "success"}, status: :created }
      #else
      #  format.html { 
      #    flash.now[:notice]="Save proccess coudn't be completed!" 
      #    render :new 
      #  }
      #  format.json { render json: @product.errors, status: :unprocessable_entity}
      #end
    end
  end
  
  def destroy
  end    

  private

    def schedule_item_params
      params.require(:schedule_item).permit()
    end
end
