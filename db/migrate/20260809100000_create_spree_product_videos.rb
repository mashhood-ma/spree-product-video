class CreateSpreeProductVideos < ActiveRecord::Migration[8.1]
  def change
    create_table :spree_product_videos do |t|
      t.references :product,
        null: false,
        foreign_key: { to_table: :spree_products },
        index: { unique: true }

      t.string :url, null: false
      t.string :title

      t.timestamps
    end
  end
end