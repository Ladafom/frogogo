require 'faker'
require 'open-uri'

Faker::Config.locale = 'ru'

Product.destroy_all
Cart.destroy_all
CartProduct.destroy_all

cart = Cart.create!

5.times do
  product = Product.create!(
    name: Faker::Commerce.product_name,
    price: Faker::Commerce.price(range: 500.0..5000.0),
  )

  file = URI.open(Faker::LoremFlickr.image(size: "300x300", search_terms: [ 'product' ]))
  product.image.attach(
    io: file,
    filename: "#{product.name.parameterize}.jpg",
    content_type: 'image/jpeg'
  )
  puts product.id.inspect

  CartProduct.create!(
    cart_id: cart.id,
    product_id: product.id,
    quantity: rand(1..5)
  )

  puts "Product created: #{product.name}"
end

puts "Seeds done"
