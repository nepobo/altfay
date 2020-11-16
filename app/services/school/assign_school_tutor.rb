class School::AssignSchoolTutor 
  
  attr_reader :opts, :user, :school
  
  def initialize(school, user, opts)
    @school = school
    @user = user
    @opts = opts
  end
  
  def perform
    subjects = school.subjects.where(id: opts[:subject_ids])
    groups = school.groups.where(id: opts[:group_ids])
    subjects.each do |subject|
      groups.each do |group|
        Company::Group::Subject.create({ user_id: user.id,
                                         group_id: group.id,
                                         company_subject_id: subject.id       
                                       })
      end  
    end  
  end
    
end 