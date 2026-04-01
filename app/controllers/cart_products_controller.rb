class CartProductsController < ApplicationController
  before_action :set_cart, only: [ :destroy ]
  before_action :set_cart_product, only: [ :destroy ]

  def destroy
    @cart_product.destroy

    respond_to do |format|
      format.turbo_stream do
        render turbo_stream: [
          turbo_stream.remove(@cart_product),
          turbo_stream.replace("cart_summary", partial: "cart/summary", locals: { cart: @cart })
        ]
      end
      format.html { redirect_to cart_path }
    end
  end

  private

  def set_cart
    @cart = Cart.first
  end

  def set_cart_product
    @cart_product = @cart.cart_products.find(params[:id])
  end
end
