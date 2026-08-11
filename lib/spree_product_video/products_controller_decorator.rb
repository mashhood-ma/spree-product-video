module SpreeProductVideo
  module ProductsControllerDecorator
    def create
      super
      save_product_video if @product&.persisted?
    end

    def update
      super
      save_product_video if @product&.persisted?
    end

    private

    def save_product_video
      Rails.logger.warn "=== PRODUCT VIDEO DEBUG ==="
      Rails.logger.warn "Product: #{@product.inspect}"
      Rails.logger.warn "Params: #{params[:product_video].inspect}"

      video_params = params[:product_video]

      return if video_params.blank?

      video = @product.product_video || @product.build_product_video

      Rails.logger.warn "Video before: #{video.inspect}"

      video.title = video_params[:title]
      video.url = video_params[:url]

      Rails.logger.warn "Video after: #{video.inspect}"

      video.save!

      Rails.logger.warn "Video saved: #{video.persisted?}"
      Rails.logger.warn "Video ID: #{video.id}"
      Rails.logger.warn "=========================="
    end
  end
end