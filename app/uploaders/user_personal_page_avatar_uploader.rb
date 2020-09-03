class UserPersonalPageAvatarUploader < CarrierWave::Uploader::Base
  include CarrierWave::MiniMagick

  storage :file

  def store_dir
    "uploads/#{model.class.to_s.underscore}/#{mounted_as}/#{model.id}"
  end

  def default_url(*args)
     ActionController::Base.helpers.asset_path("dashboard/fallbacks/page_avatar/" + [version_name, "default.jpg"].compact.join('_'))
  end

  version :thumb do
    process resize_to_fill: [350, 350]
  end

  def extension_whitelist
     %w(jpg jpeg png)
  end
end
