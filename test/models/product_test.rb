require "test_helper"

class ProductTest < ActiveSupport::TestCase
  test "should not save product with invalid data" do
    long_name = "a" * 256
    short_name = "a"
    negative_price = -1
    non_numeric_price = "100a"
    valid_price = 1
    valid_name = "abc"

    invalid_cases = [
      { attrs: { price: valid_price }, error: "Name can't be blank" },
      { attrs: { name: short_name, price: valid_price }, error: "Name is too short (minimum is 3 characters)" },
      { attrs: { name: long_name, price: valid_price }, error: "Name is too long (maximum is 255 characters)" },

      { attrs: { name: valid_name }, error: "Price can't be blank" },
      { attrs: { name: valid_name, price: negative_price }, error: "Price must be greater than 0" },
      { attrs: { name: valid_name, price: non_numeric_price }, error: "Price is not a number" }
    ]

    invalid_cases.each do |case_data|
      product = Product.new(case_data[:attrs])
      product.valid?
      # puts "Testing case: #{case_data[:attrs]}, errors: #{product.errors.full_messages}"
      assert_includes product.errors.full_messages, case_data[:error]
    end
  end

  test "should save product with valid data" do
    valid_maximum_name = "a" * 255
    valid_minimum_name = "a2c"
    valid_price = 999.3256

    valid_cases = [
      { attrs: { name: valid_maximum_name, price: valid_price } },
      { attrs: { name: valid_minimum_name, price: valid_price } }
    ]

    valid_cases.each do |case_data|
      product = Product.new(case_data[:attrs])
      assert product.valid?
      assert product.save
    end
  end

  test "should have one attached image" do
    product = Product.new(name: "Test", price: 1)
    assert_respond_to product, :image
  end
end
