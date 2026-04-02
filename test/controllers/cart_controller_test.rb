require "test_helper"

class CartControllerTest < ActionDispatch::IntegrationTest
  setup do
    @cart = Cart.first
  end

  test "should show cart" do
    get cart_path
    assert_response :success
    @cart.cart_products.each do |cp|
      assert_includes @response.body, cp.product.name
      assert_select "div##{dom_id(cp)}"
    end
  end

  test "should clear cart" do
    assert @cart.cart_products.any?
    assert_equal 3, @cart.cart_products.count

    delete empty_cart_path, headers: { "Accept" => "text/vnd.turbo-stream.html" }

    assert_response :success
    assert_select "turbo-stream[action='update'][target='cart_main']"
    assert_empty @cart.cart_products
    assert_includes @response.body, "id=\'empty_cart_state\'"
  end
end
