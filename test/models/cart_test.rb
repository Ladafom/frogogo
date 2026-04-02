require "test_helper"

class CartTest < ActiveSupport::TestCase
  test "should not save cart with invalid data" do
    non_numeric_discount = "a"
    more_than_max_discount = 0.61
    less_than_min_discount = -1

    invalid_cases = [
      { attrs: { discount: non_numeric_discount }, error: "Discount is not a number" },
      { attrs: { discount: more_than_max_discount }, error: "Discount must be less than or equal to 0.6" },
      { attrs: { discount: less_than_min_discount }, error: "Discount must be greater than or equal to 0" },
    ]

    invalid_cases.each do |case_data|
      cart = Cart.new(case_data[:attrs])
      cart.valid?
      # puts "Testing case: #{case_data[:attrs]}, errors: #{cart.errors.full_messages}"
      assert_includes cart.errors.full_messages, case_data[:error]
    end
  end

  test "should save cart with no discount data" do
    cart = Cart.new()
    assert cart.save
  end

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

  test "calculates total price with no discount correctly" do
    cart = carts(:cart_two)
    total = (10 * products(:product_one).price) + products(:product_two).price
    assert_equal total, cart.get_total_price_with_discount
  end

  test "calculates total price with max discount correctly" do
    cart = carts(:cart_one)
    total = (3 * products(:product_one).price) + products(:product_two).price + (2 *  products(:product_three).price)
    expected_total_with_discount = total - Cart::MAX_DISCOUNT_IN_RUB
    assert_equal expected_total_with_discount, cart.get_total_price_with_discount
  end

  test "calculates total price with coef discount correctly" do
    cart = carts(:cart_three)
    total = (2 * products(:product_one).price)
    expected_total_with_discount = total - total * cart.discount
    assert_equal expected_total_with_discount, cart.get_total_price_with_discount
  end
end
