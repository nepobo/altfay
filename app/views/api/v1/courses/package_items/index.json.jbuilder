json.array! @package_items do |package_item|
  json.partial! 'package_item', package_item: package_item
end