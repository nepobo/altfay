class Refinery::StaticController < ApplicationController
  
  def agreement
    send_file(
      'public/agreement.pdf',
      filename: 'agreement.pdf',
      disposition: 'inline',
      type: 'application/pdf'
    )
  end
  
  def android_app
    send_file(
      'public/altfay.apk',
      filename: 'altfay.apk',
      disposition: 'attachment'
    )
  end 

end
