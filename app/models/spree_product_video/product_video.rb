# app/models/spree_product_video/product_video.rb

module SpreeProductVideo
  class ProductVideo < ApplicationRecord
    self.table_name = "spree_product_videos"

    belongs_to :product,
               class_name: "Spree::Product",
               foreign_key: :product_id

    validates :url, presence: true
  end
end