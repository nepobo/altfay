json.array! @recordings do |recording| 
  json.partial! 'recording', recording: recording
end  