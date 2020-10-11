class User::HomeworkGroup < ApplicationRecord
  self.table_name = "user_homework_groups"

  belongs_to :group
  belongs_to :homework
end  