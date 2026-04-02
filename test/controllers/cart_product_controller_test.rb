require "test_helper"

class CartProductControllerTest < ActionDispatch::IntegrationTest
  setup do
    @cart = Cart.first
  end

  test "should delete cart product" do
    cart_product = cart_products(:cart_product_one)

    get cart_path
    assert_response :success
    assert_select "div##{dom_id(cart_product)}"

    assert_difference("CartProduct.count", -1) do
      delete cart_cart_product_path(cart_product), headers: { "Accept" => "text/vnd.turbo-stream.html" }
    end

    assert_response :success
    assert_select "turbo-stream[action='update'][target='cart_main']"
    assert_not_select "div##{dom_id(cart_product)}"
  end

  test "should increase quantity of cart product" do
    cart_product = cart_products(:cart_product_one)

    get cart_path
    assert_response :success
    assert_select "div#cart_product_#{cart_product.id}_quantity"

    assert_difference -> { cart_product.reload.quantity }, 1 do
      patch increase_quantity_cart_cart_product_path(cart_product), headers: { "Accept" => "text/vnd.turbo-stream.html" }
    end

    assert_response :success
    assert_select "turbo-stream[action='replace'][target='cart_product_#{cart_product.id}_quantity']"
    assert_select "turbo-stream[action='replace'][target='cart_summary']"
  end

  test "should decrease quantity of cart product" do
    cart_product = cart_products(:cart_product_one)

    get cart_path
    assert_response :success
    assert_select "div#cart_product_#{cart_product.id}_quantity"

    assert_difference -> { cart_product.reload.quantity }, -1 do
      patch decrease_quantity_cart_cart_product_path(cart_product), headers: { "Accept" => "text/vnd.turbo-stream.html" }
    end

    assert_response :success
    assert_select "turbo-stream[action='replace'][target='cart_product_#{cart_product.id}_quantity']"
    assert_select "turbo-stream[action='replace'][target='cart_summary']"
  end
end
