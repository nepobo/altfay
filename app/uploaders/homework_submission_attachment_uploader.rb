class HomeworkSubmissionAttachmentUploader < CarrierWave::Uploader::Base
  storage :file

  def store_dir
    "uploads/#{model.class.to_s.underscore}/#{mounted_as}/#{model.id}"
  end

  def extension_whitelist
     %w(xls xlsx pdf doc docx txt zip rar jpg png jpeg gif tif tiff)
  end
end
