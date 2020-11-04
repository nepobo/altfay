module FileTypeIcon
  
  def self.for_file_type mime
    mimes = {
      'image': 'fa-file-image-o',
      'audio': 'fa-file-audio-o',
      'video': 'fa-file-video-o',
      # Documents
      'application/pdf': 'fa-file-pdf-o',
      'application/msword': 'fa-file-word-o',
      'application/vnd.ms-word': 'fa-file-word-o',
      'application/vnd.oasis.opendocument.text': 'fa-file-word-o',
      'application/vnd.openxmlformats-officedocument.wordprocessingml': 'fa-file-word-o',
      'application/vnd.openxmlformats-officedocument.wordprocessingml.document': 'fa-file-word-o',
      'application/vnd.ms-excel': 'fa-file-excel',
      'application/vnd.openxmlformats-officedocument.spreadsheetml': 'fa-file-excel',
      'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet': 'fa-file-excel',
      'application/vnd.oasis.opendocument.spreadsheet': 'fa-file-excel',
      'application/vnd.ms-powerpoint': 'fa-file-powerpoint',
      'application/vnd.openxmlformats-officedocument.presentationml': 'fa-file-powerpoint',
      'application/vnd.oasis.opendocument.presentation': 'fa-file-powerpoint',
      'text/plain': 'fa-file-text-o',
      'text/html': 'fa-file-code-o',
      'application/json': 'fa-file-code-o',
      # Archives
      'application/gzip': 'fa-file-archive-o',
      'application/zip': 'fa-file-archive-o',
    }.with_indifferent_access

    if mime
      m = mimes[mime.split('/').first]
      m ||= mimes[mime]
    end

    m ||= 'fa-file-o'

    "fa #{m}"    
  end
  
  def self.color mime
    mimes = {
      'image': 'tx-indigo',
      'audio': 'tx-info',
      'video': 'fa-file-video',
      # Documents
      'application/pdf': 'tx-danger',
      'application/msword': 'tx-primary',
      'application/vnd.ms-word': 'tx-primary',
      'application/vnd.oasis.opendocument.text': 'tx-primary',
      'application/vnd.openxmlformats-officedocument.wordprocessingml': 'tx-primary',
      'application/vnd.openxmlformats-officedocument.wordprocessingml.document': 'tx-primary',
      'application/vnd.ms-excel': 'tx-success',
      'application/vnd.openxmlformats-officedocument.spreadsheetml': 'tx-success',
      'application/vnd.oasis.opendocument.spreadsheet': 'tx-success',
      'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet': 'tx-success',
      'application/vnd.ms-powerpoint': 'tx-orange',
      'application/vnd.openxmlformats-officedocument.presentationml': 'tx-orange',
      'application/vnd.oasis.opendocument.presentation': 'tx-orange',
      'text/plain': 'tx-gray-600',
      'text/html': 'tx-orange',
      'application/json': 'tx-purple',
      # Archives
      'application/gzip': 'tx-primary',
      'application/zip': 'tx-primary',
    }.with_indifferent_access

    if mime
      m = mimes[mime.split('/').first]
      m ||= mimes[mime]
    end

    m ||= 'tx-gray-600'

    "#{m}"    
  end
end
