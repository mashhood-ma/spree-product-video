module SpreeProductVideo
  module ProductSerializerDecorator
    def self.prepended(base)
      base.attribute :product_video do |product|
        video = product.product_video

        if video
          {
            title: video.title,
            url: video.url
          }
        end
      end
    end
  end
end