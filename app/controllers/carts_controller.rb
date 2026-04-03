class CartsController < ApplicationController
  before_action :set_cart

  def show
  end

  def update
    if @cart.update(cart_params)
      respond_to do |format|
        format.turbo_stream do
          render turbo_stream:
            turbo_stream.replace("cart_summary", partial: "carts/summary", locals: { cart: @cart })
        end
        format.html { redirect_to cart_path }
      end
    else
      respond_to do |format|
        format.turbo_stream do
          render turbo_stream:
            turbo_stream.replace("cart_summary", partial: "carts/summary", locals: { cart: @cart }),
            status: :unprocessable_entity
        end
        format.html { render :show, status: :unprocessable_entity }
      end
    end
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
    @cart = Cart.includes(:products).first
  end

  def cart_params
    params.expect(cart: [ :discount ])
  end
end
