require "test_helper"

class CartTest < ActiveSupport::TestCase
  test "calculates total items correctly" do
    cart = carts(:cart_one)
    assert_equal 6, cart.get_total_items
  end

  test "calculates total price correctly" do
    cart = carts(:cart_one)
    expected_total = (3 * products(:product_one).price) + products(:product_two).price + (2 *  products(:product_three).price)
    assert_equal expected_total, cart.get_total_price
  end

  test "clear cart correctly" do
    cart = carts(:cart_one)
    cart.empty!
    assert_equal 0, cart.cart_products.count
  end
end
