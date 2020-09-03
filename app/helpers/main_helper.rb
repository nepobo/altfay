# frozen_string_literal: true

module MainHelper
  def humanize_boolean_val(is_true)
    is_true ? t('_yes') : t('_no')
  end  
end
