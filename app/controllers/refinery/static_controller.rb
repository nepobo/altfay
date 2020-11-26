class Refinery::StaticController < ApplicationController
  
  def agreement
    send_file(
      'public/agreement.pdf',
      filename: 'agreement.pdf',
      disposition: 'inline',
      type: 'application/pdf'
    )
  end  

end
