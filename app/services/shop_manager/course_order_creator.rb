module CourseManager
  class CourseOrderCreator

    def initialize(user, course)
      @user = user
      @course = course
    end

    def perform
      order = @user.orders
                   .checkout
                   .joins(:line_item)
                   .where('shop_line_items.content_id = ? AND
                           shop_line_items.content_type = ?',
                           @course.id, 'Course::Entity'
                        )
                   .first
      return order if order.present?

      order = @user.orders.new
      line_item = order.build_line_item(content_id: @course.id,
                                        content_type: @course.class.name)

      order.save && line_item.save ? order : nil
    end

  end
end