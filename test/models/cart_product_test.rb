require "test_helper"

class CartProductTest < ActiveSupport::TestCase
  test "should not save cart product with invalid data" do
    non_integer_quantity = 1.1
    non_numeric_quantity = "1a"
    less_than_min_quantity = 0
    more_than_max_quantity = 11
    valid_quantity = 5
    cart_key = carts(:cart_one).id
    product_key = products(:product_one).id

    invalid_cases = [
      { attrs: { quantity: non_integer_quantity, cart_id: cart_key, product_id: product_key }, error: "Quantity must be an integer" },
      { attrs: { quantity: non_numeric_quantity, cart_id: cart_key, product_id: product_key }, error: "Quantity is not a number" },
      { attrs: { quantity: less_than_min_quantity, cart_id: cart_key, product_id: product_key }, error: "Quantity must be greater than or equal to 1" },
      { attrs: { quantity: more_than_max_quantity, cart_id: cart_key, product_id: product_key }, error: "Quantity must be less than or equal to 10" },
      { attrs: { cart_id: cart_key, product_id: product_key }, error: "Quantity is not a number" },
      { attrs: { quantity: valid_quantity, cart_id: cart_key }, error: "Product must exist" },
      { attrs: { quantity: valid_quantity, product_id: product_key }, error: "Cart must exist" }
    ]

    invalid_cases.each do |case_data|
      cart_product = CartProduct.new(case_data[:attrs])
      cart_product.valid?
      # puts "Testing case: #{case_data[:attrs]}, errors: #{cart_product.errors.full_messages}"
      assert_includes cart_product.errors.full_messages, case_data[:error]
    end
  end

  test "calculates price with quantity correctly" do
    cart_product = cart_products(:cart_product_one)
    expected_total = (3 * products(:product_one).price)
    assert_equal expected_total, cart_product.price_with_quantity
  end

  test "should increase quantity below max" do
    cart_product = cart_products(:cart_product_one)
    assert_difference "cart_product.quantity", 1 do
      cart_product.increase_quantity!
    end
  end

  test "should decrease quantity above min" do
    cart_product = cart_products(:cart_product_one)
    assert_difference "cart_product.quantity", -1 do
      cart_product.decrease_quantity!
    end
  end

  test "should not increase quantity if quantity is max" do
    cart_product = cart_products(:cart_product_max)
    assert_no_difference "cart_product.quantity" do
      cart_product.increase_quantity!
    end
  end

  test "decrease quantity if quantity is min" do
    cart_product = cart_products(:cart_product_min)
    assert_no_difference "cart_product.quantity" do
      cart_product.decrease_quantity!
    end
  end
end
