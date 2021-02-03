module FoldersHelper
  
  def nested_folders_list(folders:, use_full_name: false, parent: nil)
    result = []
    folders.map do |folder, sub_folders|
      folder_name= use_full_name ? folder.full_name : ('- ' * folder.depth) + folder.name
      result << [folder_name, folder.id, parent.try(:id)]
      result += nested_folders_list(folders: sub_folders, use_full_name: use_full_name, parent: folder) unless sub_folders.blank?
    end
    result
  end
  
  def file_structure_json_list(files:, folders:, only_video:)
    result = []
    folders.map do |folder, sub_folders|
      node = {value: "folder-#{folder.id}", label: folder.name}
      node[:children] = file_structure_json_list(files: [], 
                                                 folders: sub_folders, 
                                                 only_video: only_video)
      folder_files = only_video ? folder.files.videos : folder.files
      folder_files.ordered.each do |file|
        node[:children] << {value: file.id, label: file.name}
      end  
      result << node
    end
    files.each do |file|
      result << {value: file.id, label: file.name}
    end  
    result
  end
  
end  