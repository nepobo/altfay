class RenameTables < ActiveRecord::Migration[6.0]
  def change
    rename_table :user_groups, :groups
    rename_table :user_group_contents, :group_contents
    rename_table :user_group_members, :group_members
    rename_table :user_group_members_imports, :group_members_imports
    rename_table :user_homeworks, :homeworks
    rename_table :user_homework_groups, :homework_groups
    rename_table :user_homework_attachments, :homework_attachments
    rename_table :user_homework_submission_attachments, :homework_submission_attachments
    rename_table :user_homework_submissions, :homework_submissions
    
    rename_table :user_videos, :storage_videos
    rename_table :user_video_time_stamps, :storage_video_time_stamps
    rename_table :user_documents, :storage_documents
    rename_table :user_files, :storage_files
    rename_table :user_folders, :storage_folders
  end
end
