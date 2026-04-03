class CartsController < ApplicationController
  before_action :set_cart

  def show
  end

  def update
    if @cart.update(cart_params)
      respond_to do |format|
        format.turbo_stream
        format.html { render :show }
      end
    else
      respond_to do |format|
        format.turbo_stream { render status: :unprocessable_entity }
        format.html { render :show, status: :unprocessable_entity }
      end
    end
  end

  def empty
    @cart.empty!

    respond_to do |format|
      format.turbo_stream
      format.html { redirect_to cart_path }
    end
  end

  private

  def set_cart
    @cart = Cart.includes(products: { image_attachment: :blob }).first
  end

  def cart_params
    params.expect(cart: [ :discount ])
  end
end
