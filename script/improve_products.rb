# Improve the 90 generated Omart Modest Wear products.
# Run with: bin/rails runner script/improve_products.rb

colors = [
  "Midnight Blue", "Dusty Rose", "Sage Green",
  "Mocha", "Emerald", "Champagne", "Olive",
  "Burgundy", "Soft Lilac", "Charcoal",
  "Sand Beige", "Ivory", "Terracotta",
  "Slate Grey", "Chocolate", "Blush Pink",
  "Forest Green", "Deep Plum"
]

catalogue = {
  "Abayas" => {
    styles: [ "Everyday Abaya", "Embroidered Abaya", "Open-Front Abaya" ],
    description: "A beautifully designed modest abaya with a comfortable, flowing silhouette, perfect for everyday wear and special occasions.",
    prices: [ 59.99, 79.99, 99.99, 119.99 ]
  },
  "Hijabs" => {
    styles: [ "Chiffon Hijab", "Jersey Hijab", "Modal Hijab" ],
    description: "A soft, breathable hijab designed for comfortable styling, with elegant draping and versatile everyday wear.",
    prices: [ 14.99, 19.99, 24.99, 29.99 ]
  },
  "Modest Dresses" => {
    styles: [ "Maxi Dress", "Pleated Dress", "A-Line Dress" ],
    description: "An elegant full-length modest dress featuring a relaxed fit, graceful movement, and a timeless feminine design.",
    prices: [ 49.99, 69.99, 89.99, 109.99 ]
  },
  "Two-Piece Sets" => {
    styles: [ "Linen Co-ord Set", "Tunic and Trouser Set", "Relaxed Two-Piece Set" ],
    description: "A coordinated modest outfit featuring a comfortable top and matching trousers, ideal for effortless everyday styling.",
    prices: [ 59.99, 74.99, 89.99, 99.99 ]
  },
  "Accessories" => {
    styles: [ "Hijab Brooch", "Scarf Ring", "Hijab Undercap" ],
    description: "A stylish and practical modest-fashion accessory designed to complement your hijab and complete your outfit.",
    prices: [ 7.99, 9.99, 12.99, 16.99 ]
  }
}

generated_products = Product
  .where("name LIKE ?", "% Collection %")
  .order(:id)
  .to_a

unless generated_products.length == 90
  abort "Expected 90 generated products, found #{generated_products.length}. No changes made."
end

category_groups = generated_products.group_by { |product| product.category.name }

unless category_groups.keys.sort == catalogue.keys.sort &&
       category_groups.values.all? { |products| products.length == 18 }
  abort "Unexpected category distribution. No changes made."
end

ActiveRecord::Base.transaction do
  category_groups.each do |category_name, products|
    details = catalogue.fetch(category_name)

    products.each_with_index do |product, index|
      color = colors[index]
      style = details[:styles][index % details[:styles].length]

      product.update!(
        name: "#{color} #{style}",
        description: details[:description],
        price: details[:prices][index % details[:prices].length]
      )
    end
  end
end

puts "Successfully improved #{generated_products.length} products."
puts "Total products: #{Product.count}"
