class CartProductsController < ApplicationController
  before_action :set_cart_product

  def destroy
    @cart_product.destroy
    respond_to do |format|
      format.html { redirect_to cart_path }
      format.turbo_stream
    end
  end

  def increase_quantity
    @cart_product.increase_quantity!
    respond_to do |format|
      format.html { redirect_to cart_path }
      format.turbo_stream { render :update_quantity }
    end
  end

  def decrease_quantity
    @cart_product.decrease_quantity!
    respond_to do |format|
      format.html { redirect_to cart_path }
      format.turbo_stream { render :update_quantity }
    end
  end

  private

  def set_cart
    # из ТЗ считаем, что корзина может быть только одна
    @cart = Cart.first
  end

  def set_cart_product
    set_cart
    @cart_product = @cart.cart_products.find(params[:id])
  end
end
