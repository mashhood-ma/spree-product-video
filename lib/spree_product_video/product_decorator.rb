module SpreeProductVideo
  module ProductDecorator
    def self.prepended(base)
      base.has_one :product_video,
                   class_name: "SpreeProductVideo::ProductVideo",
                   dependent: :destroy
    end
  end
end