import gleam/order.{type Order}
import gleam/float
import gleam/list

pub type City {
  City(name: String, temperature: Temperature)
}

pub type Temperature {
  Celsius(Float)
  Fahrenheit(Float)
}

pub fn fahrenheit_to_celsius(f: Float) -> Float {
  {f -. 32.0} /. 1.8
}

pub fn compare_temperature(left: Temperature, right: Temperature) -> Order {
  let t1 = case left {
    Celsius(temp) -> temp
    Fahrenheit(temp) -> fahrenheit_to_celsius(temp)
  }

  let t2 = case right {
    Celsius(temp) -> temp
    Fahrenheit(temp) -> fahrenheit_to_celsius(temp)
  }

  float.compare(t1, t2)
}

pub fn sort_cities_by_temperature(cities: List(City)) -> List(City) {
  list.sort(cities, fn(a, b) { compare_temperature(a.temperature, b.temperature) })
}
