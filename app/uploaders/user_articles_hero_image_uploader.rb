class UserArticlesHeroImageUploader < CarrierWave::Uploader::Base
  include CarrierWave::MiniMagick

  storage :file

  def store_dir
    "uploads/#{model.class.to_s.underscore}/#{mounted_as}/#{model.id}"
  end

  def default_url(*args)
     ActionController::Base.helpers.asset_path("dashboard/fallbacks/avatar/" + [version_name, "default.jpg"].compact.join('_'))
  end

  process resize_to_limit: [1200, 1200]

  def extension_whitelist
     %w(jpg jpeg png)
  end
end
