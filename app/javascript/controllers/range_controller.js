import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ['range', 'rangeValue', 'rangeForm']
  static values = {
    total: Number,
    maxDiscount: Number
  }

  submit() {
    this.rangeFormTarget.requestSubmit()
  }

  changeValue() {
    const discount_coef = parseFloat(this.rangeTarget.value)

    let rub = this.totalValue * discount_coef
    if (rub > this.maxDiscountValue) rub = this.maxDiscountValue
    
    const value = Intl.NumberFormat("ru-RU")
    .format(rub)
    .replace(",", ".")
    this.rangeValueTarget.textContent = `${value} ₽`
  }
}
