class CartsController < ApplicationController
  before_action :set_cart

  def show
    @cart_products = @cart.cart_products.includes(:product)
  end

  private

  def set_cart
    @cart = Cart.first
  end
end
