class Api::V1::CoursesController < DashboardApiController
  respond_to :json

  before_action :init_course, only: [:show, :update, :destroy]

  def index
    @courses = current_user.courses.includes(:category).ordered
  end

  def show
  end

  def update
    image_data = course_params[:image]

    if @course.update(course_params.except(:image))
      if image_data
        MediaManager::CourseImageCreator.new(@course, image_data).perform
        @course.touch
      end

      render partial: 'course', locals: { course: @course }
    else
      render json: @course.errors, status: :unprocessable_entity
    end
  end

  def destroy
    @course.destroy
    render json: { success: true }
  end

  private

  def init_course
    @course = current_user.courses.find params[:id]
  end

  def course_params
    params.require(:course).permit(:title,
                                   :sub_title,
                                   :course_category_id,
                                   :description,
                                   :image,
                                   :status,
                                   :expiry_period,
                                   :promo_video_id,
                                   course_price_attributes: {})
  end

end