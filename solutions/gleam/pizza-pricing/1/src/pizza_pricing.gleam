pub type Pizza {
  Margherita
  Caprese
  Formaggio
  ExtraSauce(Pizza)
  ExtraToppings(Pizza)
}

pub fn pizza_price(pizza: Pizza) -> Int {
  do_pizza_price(pizza, 0)
}

fn do_pizza_price(pizza: Pizza, price: Int) -> Int {
  case pizza {
    Margherita -> price + 7
    Caprese -> price + 9
    Formaggio -> price + 10
    ExtraSauce(pizza) -> do_pizza_price(pizza, price + 1)
    ExtraToppings(pizza) -> do_pizza_price(pizza, price + 2)
  }
}

pub fn order_price(order: List(Pizza)) -> Int {
  case order {
    [pizza1] -> 3 + pizza_price(pizza1)
    [pizza1, pizza2] -> 2 + pizza_price(pizza1) + pizza_price(pizza2)
    _ -> do_order_price(order, 0)
  }
}

fn do_order_price(order: List(Pizza), price: Int) -> Int {
  case order {
    [pizza, ..rest] -> do_order_price(rest, price + pizza_price(pizza))
    [] -> price
  }
}
