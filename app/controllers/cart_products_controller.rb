class CartProductsController < ApplicationController
  before_action :set_cart_product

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

  def increase_quantity
    @cart_product.with_lock do
      unless @cart_product.quantity >= CartProduct::MAX_CARD_PRODUCT_QUANTITY
        @cart_product.quantity += 1
        @cart_product.save!
      end
    end

    respond_quantity_update
  end

  def decrease_quantity
    @cart_product.with_lock do
      unless @cart_product.quantity <= CartProduct::MIN_CARD_PRODUCT_QUANTITY
        @cart_product.quantity -= 1
        @cart_product.save!
      end
    end

    respond_quantity_update
  end

  private

  def set_cart
    @cart = Cart.first
  end

  def set_cart_product
    set_cart
    @cart_product = @cart.cart_products.find(params[:id])
  end

  def respond_quantity_update
    respond_to do |format|
      format.turbo_stream do
        render turbo_stream: turbo_stream.replace(
          "cart_product_#{@cart_product.id}_quantity",
          partial: "manage_quantity",
          locals: { cart_product: @cart_product }
        )
      end
      format.html { redirect_to cart_path }
    end
  end
end
