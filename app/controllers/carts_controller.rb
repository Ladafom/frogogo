class CartsController < ApplicationController
  before_action :set_cart

  def show
  end

  def empty
    @cart.empty!

    respond_to do |format|
      format.turbo_stream do
        render turbo_stream:
          turbo_stream.update(
            "cart_main",
            partial: "carts/cart",
            locals: { cart: @cart }
          )
      end
      format.html { redirect_to cart_path }
    end
  end

  private

  def set_cart
    @cart = Cart.first
  end
end
