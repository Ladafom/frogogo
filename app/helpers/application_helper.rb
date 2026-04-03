module ApplicationHelper
  def money_format(number)
    number_with_delimiter(number, delimiter: " ")
  end

  def ru_pluralize(count, one, few, many)
    form = case count % 100
    when 11..14
      many
    else
      case count % 10
      when 1
        one
      when 2..4
        few
      else
        many
      end
    end

    "#{count} #{form}"
  end

  def ceil_to(value, precision)
    coef = 10 ** precision
    (value * coef).ceil / coef.to_f
  end
end
