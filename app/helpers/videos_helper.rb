module VideosHelper 
  
  def video_human_status(video)
    case video.status
    when 'uploaded'
      content_tag(:span, "Загружено", class: "badge badge-warning")
    when 'transcoding'
      content_tag(:span, "В обработке", class: "badge badge-warning")
    when 'ready'
      'Готово к просмотру'
    when 'failed'
      content_tag(:span, "Ошибка при обработке файла", class: "badge badge-danger")
    end        
  end 
  
end
