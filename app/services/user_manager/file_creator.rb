module UserManager
  class FileCreator

    attr_reader :opts, :user

    def initialize(user, opts)
      @user = user
      @opts = opts
    end

    def perform
      ActiveRecord::Base.transaction do
        content = if opts[:file_type].include?("video")
          user.videos.new(opts.except(:folder_id))
        else
          user.documents.new(opts.except(:folder_id))
        end
        content.save!

        file = user.files.new({content_id: content.id,
                               content_type: content.class.name,
                               name: content.file_orig_name,
                               creator_id: user.id})

        file.folder_id = opts[:folder_id] if opts[:folder_id].present?

        file.save!
        file
      end
    end

  end
end