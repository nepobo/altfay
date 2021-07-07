namespace :temp do
  task :run_package_course_updates :environment do
    Course::License.update_all(type: 'Course::GeneralCourseLicense')

    Survey::Entity.all.each do |survey|
      course = survey.course
      survey.answers.each do |answer|
        license = course.licenses.where(user_id: answer.user_id).first
        next if license.blank?
        answer.update(license_id: license.id) if answer.license.blank?
      end
    end
  end

  task update_content_types: :environment do
    #chat message attachments
    video_attachments = Chat::MessageAttachment.where(attachment_type: 'User::Video')
    video_attachments.update_all(attachment_type: 'Storage::Video')
    document_attachments = Chat::MessageAttachment.where(attachment_type: 'User::Document')
    document_attachments.update_all(attachment_type: 'Storage::Document')
    file_attachments = Chat::MessageAttachment.where(attachment_type: 'User::File')
    file_attachments.update_all(attachment_type: 'Storage::File')
    #lection resource
    lection_resources = Course::LectionResource.where(content_type: 'User::File')
    lection_resources.update_all(content_type: 'Storage::File')
    #lection content
    lections = Course::Lection.where(content_type: 'User::File')
    lections.update_all(content_type: 'Storage::File')
    #homework attachment
    document_attachments = Homework::Attachment.where(attachable_type: 'User::Document')
    document_attachments.update_all(attachable_type: 'Storage::Document')
    video_attachments = Homework::Attachment.where(attachable_type: 'User::Video')
    video_attachments.update_all(attachable_type: 'Storage::Video')
    files_attachments = Homework::Attachment.where(attachable_type: 'User::File')
    files_attachments.update_all(attachable_type: 'Storage::File')
    #homework submissions
    files_attachments = Homework::SubmissionAttachment.where(attachable_type: 'User::File')
    files_attachments.update_all(attachable_type: 'Storage::File')
    #files
    document_attachments = Storage::File.where(content_type: 'User::Document')
    document_attachments.update_all(content_type: 'Storage::Document')
    video_attachments = Storage::File.where(content_type: 'User::Video')
    video_attachments.update_all(content_type: 'Storage::Video')
    #folders
    homework_folders = Storage::Folder.where(belongable_type: "User::Homework")
    homework_folders.update_all(belongable_type: 'Homework')
    submission_folders = Storage::Folder.where(belongable_type: "User::Homework::Submission")
    submission_folders.update_all(belongable_type: 'Homework::Submission')
  end
end