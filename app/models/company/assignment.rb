class Company::Assignment < ApplicationRecord
  self.table_name = 'company_assignments'
  
  belongs_to :company
  
  belongs_to :tutor, class_name: 'User', 
                     foreign_key: :user_id
  
  belongs_to :company_group, class_name: 'Company::CompanyGroup',
                             foreign_key: :company_group_id
                             
  has_one :tutor_group, class_name: 'Group', 
                        foreign_key: :company_assignment_id,
                        dependent: :destroy
  
  after_create :create_tutor_group
  
  scope :ordered, -> { includes(:company_group).order('company_groups.name') }
  
  private 
  
  def create_tutor_group
    tutor_group = tutor.groups.new(name: company_group.name,
                                   company_group_id: company_group.id,
                                   company_assignment_id: self.id)
    if tutor_group.save  
      tutor_group.add_members(company_group.members.pluck(:user_id))
      company_group.members.each { |member| tutor.add_subscriber(member.user) }
    end      
  end                      

end