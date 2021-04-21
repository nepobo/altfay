module Course
  module Transformation
    class Task < ApplicationRecord
      #task items variants
      LETTING_GO_OF_SOULS  = 'letting_go_of_souls' #Отпускание душ постановление 
      GENERIC_DECREE_FATHER = 'generic_decree_father' #Родовое постановление
      GENERIC_DECREE_MOTHER = 'generic_decree_mother' #Родовое постановление
      FAMILY_TREE_INTRO = 'family_tree_intro' #Древо рода введение
      FAMILY_TREE_PSALM90 = 'family_tree_psalm90' #псалом 90
      FAMILY_TREE_PSALM39 = 'family_tree_psalm39' #псалом 39
      FAMILY_TREE_SYMBOL_OF_FAITH = 'family_tree_symbol_of_faith' #символ веры
      FAMILY_TREE_APPEAL = 'family_tree_appeal' #обращение к роду
      FAMILY_TREE_APPEAL2 = 'family_tree_appeal2' #обращение к роду 2
      PRACTICE_3_INTRO = 'practice_3_intro' #практика 3 введение
      CANDLE_AFFIRMATION = 'candle_affirmation' #аффирмации со свечей
      PRAYER_WITH_ICON_FOR_MAN = 'prayer_with_icon_for_man' #молитва для мужчин
      PRAYER_WITH_ICON_FOR_WOMAN = 'prayer_with_icon_for_woman' #молитва для женщин
      PRAYER_PURIFICATION_OF_RACE = 'prayer_purification_of_race' #молитва очищение всего рода
       
      belongs_to :license, class_name: 'Course::License',
                           foreign_key: :license_id
                           
      has_many :items, class_name: 'Course::Transformation::TaskItem',
                       foreign_key: :task_id,
                       dependent: :destroy
      
      before_create :set_position
      
      scope :ordered, -> { order(:position) }
      scope :not_completed, -> { where(completed_at: nil) }
      scope :completed, -> { where.not(completed_at: nil) }
      scope :completed_today, -> { where("DATE(completed_at) = ?", Date.today) }
      
      def complete
        update_attributes(completed_at: Time.zone.now)
      end  
      
      private
      
      def set_position
        p = license.course_transformation_tasks
                   .ordered
                   .last&.position || 0
        self.position = p + 1 
      end                    
    end
  end
end      