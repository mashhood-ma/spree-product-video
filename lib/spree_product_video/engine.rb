module SpreeProductVideo
  class Engine < ::Rails::Engine
    isolate_namespace SpreeProductVideo

    initializer "spree_product_video.decorate_models" do
      config.to_prepare do
        Spree::Product.prepend(
          SpreeProductVideo::ProductDecorator
        ) unless Spree::Product < SpreeProductVideo::ProductDecorator
      end
    end

    initializer "spree_product_video.decorate_products_controller" do
      config.to_prepare do
        Spree::Admin::ProductsController.prepend(
          SpreeProductVideo::ProductsControllerDecorator
        ) unless Spree::Admin::ProductsController < SpreeProductVideo::ProductsControllerDecorator
      end
    end

   initializer "spree_product_video.decorate_product_serializer" do
  config.to_prepare do
      Spree::Api::V3::ProductSerializer.prepend(
      SpreeProductVideo::ProductSerializerDecorator
      ) unless Spree::Api::V3::ProductSerializer < SpreeProductVideo::ProductSerializerDecorator
      end
  end

    config.after_initialize do
      partials = Spree.admin.partials.product_form

      partials << "spree/admin/products/product_video" unless
        partials.include?("spree/admin/products/product_video")
    end
  end
end