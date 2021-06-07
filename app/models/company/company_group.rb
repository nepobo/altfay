class Company::CompanyGroup < ApplicationRecord
  self.table_name = 'company_groups'
  
  belongs_to :company
  
  has_many :members, class_name: 'Company::CompanyGroup::Member',
                     foreign_key: :group_id,
                     dependent: :destroy
                     
  has_many :users, through: :members
  
  has_many :assignments, class_name: 'Company::Assignment',
                         foreign_key: :company_group_id,
                         dependent: :destroy
                         
  has_many :tutors, through: :assignments
                  
  has_many :user_groups, class_name: 'Group', 
                         foreign_key: :company_group_id, 
                         dependent: :destroy
                         
  has_many :meetings, dependent: :destroy                       
  
  validates :name, presence: true
  
  scope :ordered, -> { order(:name) }
  scope :with_name, -> (name) { where("name ILIKE ?", "%#{name}%") }
  
  def add_member(user)
    return unless user
    members.create(user_id: user.id)
  end
  
  def applicants
    u_ids = members.pluck(:user_id) + [company.admin&.id] 
    company.pupils.where.not(id: u_ids).ordered
  end
  
  def add_members(user_ids)
    existing_user_ids = members.pluck(:user_id)
    user_ids.each do |u_id|
      next if u_id == company.admin&.id
      members.create!(user_id: u_id) unless existing_user_ids.include?(u_id)
    end
  end
  
  def delete_members(user_ids)
    members.where(id: params[:member_ids]).destroy_all                                                        
  end
end  
