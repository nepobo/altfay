class Course::LectionPreloader
  def self.preload(lections)
    preloader = ActiveRecord::Associations::Preloader.new
    preloader.preload(lections, :resources)
    preloader.preload(lections, :links)
    preloader.preload(lections.select { |l| l.content_type == 'User::File' }, content: [:content])
  end
end