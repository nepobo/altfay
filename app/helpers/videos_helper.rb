module VideosHelper 
  
  def video_human_status(video)
    case video.status
    when 'uploaded'
      'Загружено'
    when 'transcoding'
      'В обработке'
    when 'ready'
      'Готово к просмотру'
    when 'failed'
      'Ошибка при обработке файла'
    end        
  end 
  
end
