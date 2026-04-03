class CartProductsController < ApplicationController
  before_action :set_cart_product

  def destroy
    @cart_product.destroy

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

  def increase_quantity
    @cart_product.increase_quantity!
    respond_quantity_update
  end

  def decrease_quantity
    @cart_product.decrease_quantity!
    respond_quantity_update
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

  def respond_quantity_update
    respond_to do |format|
      format.turbo_stream do
        render turbo_stream: [
          turbo_stream.replace(
            "cart_product_#{@cart_product.id}_quantity",
            partial: "manage_quantity",
            locals: { cart_product: @cart_product }
          ),
          turbo_stream.replace("cart_summary", partial: "carts/summary", locals: { cart: @cart })
        ]
      end
      format.html { redirect_to cart_path }
    end
  end
end
