class Subscription < ApplicationRecord
  belongs_to :pupil, class_name: 'User', foreign_key: :user_id
  belongs_to :tutor, class_name: 'User', foreign_key: :tutor_id
end
