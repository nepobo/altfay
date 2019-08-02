class Subscriptions < ApplicationRecord
  belongs_to :user
  belongs_to :tutor, class_name: 'User', foreign_key: :tutor_id
end
