Gem::Specification.new do |spec|
  spec.name        = "spree_product_video"
  spec.version     = "0.1.0"
  spec.authors     = ["mashhood"]
  spec.email       = ["mashhood1388@gmail.com"]

  spec.summary     = "Product video extension for Spree Commerce"
  spec.description = "Adds video support to Spree products."
  spec.homepage    = "https://github.com/mashhood-ma/spree-product-video"
  spec.license     = "MIT"

  spec.files = Dir[
    "app/**/*",
    "config/**/*",
    "db/**/*",
    "lib/**/*",
    "*.gemspec",
    "Gemfile",
    "README.md"
  ]

  spec.add_dependency "spree"
  spec.add_dependency "spree_backend"
end