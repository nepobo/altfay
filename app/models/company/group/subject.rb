class Company::Group::Subject < ApplicationRecord
  self.table_name = "company_group_subjects"
  
  attr_accessor :group_ids, :subject_ids
  
  belongs_to :tutor, class_name: "User", foreign_key: :user_id
  belongs_to :group, class_name: "Company::Group"
  belongs_to :company_subject, class_name: "Company::Subject"
  has_one :tutor_group, class_name: "User::Group", 
                        foreign_key: :company_group_subject_id,
                        dependent: :destroy
  
  scope :ordered, -> { includes(:company_subject).order("company_subjects.title") }
  
  after_create :create_tutor_group
  after_create :create_default_meeting
  
  def title
    company_subject.title
  end  

  private 
  
  #move to background
  def create_tutor_group
    tutor_group = tutor.groups.new(name: "#{group.name} - #{company_subject.title}",
                                   company_group_id: group.id,
                                   company_group_subject_id: self.id)
    if tutor_group.save  
      tutor_group.add_members(group.members.pluck(:user_id))
      group.members.each { |member| tutor.add_subscriber(member.user) }
    end      
  end
  
  def create_default_meeting
    tutor_group.create_default_meeting if tutor_group
  end    
end  