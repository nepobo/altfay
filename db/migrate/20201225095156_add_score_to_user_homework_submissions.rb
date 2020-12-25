class AddScoreToUserHomeworkSubmissions < ActiveRecord::Migration[5.1]
  def change
    add_column :user_homework_submissions, :score, :integer
    add_column :user_homework_submissions, :accepted_at, :datetime
    add_column :user_homework_submissions, :rejected_at, :datetime
  end
end
