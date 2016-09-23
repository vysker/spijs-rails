# encoding: utf-8

class RecipeResultUploader < CarrierWave::Uploader::Base
  include CarrierWave::MiniMagick

  # Choose what kind of storage to use for this uploader:
  storage :file
  # storage :fog

  def store_dir
    "uploads/recipes/#{model.household_id}"
  end
  
  def extension_white_list
    %w(jpg jpeg png)
  end

  # Provide a default URL as a default if there hasn't been a file uploaded:
  def default_url
    '/images/recipe_placeholder_w_600.png'
  end

  def filename 
    "#{model.id}.#{file.extension}" if original_filename.present?
  end

  # Process files as they are uploaded:
  process :resize_to_fit => [600, 600]

  # Create different versions of your uploaded files:
  version :thumb do
    process :resize_to_fit => [200, 200]
  end

end
