module Survey
  class Answer < ApplicationRecord
    belongs_to :question, class_name: 'Survey::Question',
                          foreign_key: :question_id

    belongs_to :user

    belongs_to :license, class_name: 'Course::License',
                         foreign_key: :license_id,
                         required: false

    validates :data, presence: true

    validate :answer_uniqueness, on: :create

    scope :by_user, -> (user) { where(user_id: user.id) }

    scope :for_license, -> (license) { where(license_id: license.id) }

    def self.kept
      joins(:license).merge(Course::License.kept)
    end

    private

      def answer_uniqueness
        if Survey::Answer.kept.exists?(user_id: self.user_id,
                                       question_id: self.question_id,
                                       license_id: self.license_id)
           errors.add(:base, 'Dublicate answer')
        end
      end
  end
end