class AddPromoVideoIdToCourseEntities < ActiveRecord::Migration[5.1]
  def change
    add_column :course_entities, :promo_video_id, :integer
  end
end
