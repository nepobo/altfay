namespace :storage_clean do

  outdate = Time.now # - 1.month

  desc 'delete all discarded files from storage'
  task delete: :environment do
    logger = Logger.new("log/storage_clean.log")
    error_logger = Logger.new("log/storage_clean_err.log")
    discarded_files = Storage::Document.where("discarded_at <= ?", outdate)#.where(user_id: 1)
    count = discarded_files.count
    logger.info "Start new delete session"
    error_logger.info "Start new delete session"
    count_delete = 0
    discarded_files.each do |discarded_file|
      if discarded_file.destroy
        logger.info "#{discarded_file.id}: #{discarded_file.title}  #{discarded_file.file_size/1024}kb #{discarded_file.discarded_at.strftime("%d-%m-%Y:")} was deleted"
        count_delete += 1
      else
        error_logger.info "#{discarded_file.id}: #{discarded_file.title}  #{discarded_file.file_size/1024}kb #{discarded_file.discarded_at.strftime("%d-%m-%Y:")} was not deleted"
      end
    end
    logger.info "Delete session finished: #{count_delete} files was delete from #{count}"
  end

  desc 'show all discarded files from storage'
  task show: :environment do
    puts "List of discarded files early than #{outdate.strftime("%d-%m-%Y:")}"
    discarded_files = Storage::Document.where("discarded_at <= ?", outdate)#.where(user_id: 3)
    puts "Amount of files: #{discarded_files.count}"
    puts "Files size: #{discarded_files.sum(:file_size)/1024**3}Gb"

    discarded_files.each do |discarded_file|
      puts "#{discarded_file.id}: #{discarded_file.title}  #{discarded_file.file_size/1024}kb #{discarded_file.discarded_at.strftime("%d-%m-%Y:")}"
    end

  end
end
