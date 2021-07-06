module HomeworkManager
  class SubmissionAttachmentCreator

    attr_reader :opts, :user, :file_owner, :submission

    def initialize(user, submission, opts)
      @user = user
      @opts = opts
      @submission = submission
      @file_owner = submission.homework.user
    end

    def perform
      return nil unless submission
      ActiveRecord::Base.transaction do
        content = if opts[:file_type].include?('video')
          file_owner.videos.new(opts)
        else
          file_owner.documents.new(opts)
        end
        content.save!

        file = file_owner.files
                         .new({content_id: content.id,
                               content_type: content.class.name,
                               name: content.file_orig_name,
                               creator_id: user.id})

        submission_folder = find_or_create_folder
        file.folder_id = submission_folder.id if submission_folder

        file.save!

        submission.submission_attachments.create!(attachable_id: file.id,
                                                 attachable_type: 'Storage::File')

        file
      end
    end

    private

    def find_or_create_folder
      submission.reload
      folder = submission.folders.first
      return folder if folder

      folder = file_owner.folders
                         .new({name: user.full_name,
                               homeworks_folder: true,
                               parent_id: find_or_create_homework_folder.id,
                               belongable_id: submission.id,
                               belongable_type: submission.class.name})
      folder.save!
      folder
    end

    def find_or_create_homework_folder
      homework = submission.homework
      folder = homework.folders.first
      return folder if folder

      folder = file_owner.folders
                         .new({name: homework.title,
                               homeworks_folder: true,
                               parent_id: find_or_create_root_folder.id,
                               belongable_id: homework.id,
                               belongable_type: homework.class.name})
      folder.save!
      folder
    end


    def find_or_create_root_folder
      folder = file_owner.folders.roots.where(homeworks_folder: true).first
      return folder if folder
      folder = file_owner.folders.new({name: I18n.t("folder.homework_files"),
                                            homeworks_folder: true})
      folder.save!
      folder
    end

  end
end