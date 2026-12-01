pub fn append(first first: List(a), second second: List(a)) -> List(a) {
  do_append(reverse(first), second)
}
fn do_append(first first: List(a), second second: List(a)) -> List(a) {
  case first {
    [x, ..rest] -> do_append(rest, [x, ..second])
    [] -> second
  }
}

pub fn concat(lists: List(List(a))) -> List(a) {
  do_concat(lists, [])
}
fn do_concat(lists: List(List(a)), acc: List(a)) -> List(a) {
  case lists {
    [x, ..rest] -> do_concat(rest, append(acc, x))
    [] -> acc
  }
}

pub fn filter(list: List(a), function: fn(a) -> Bool) -> List(a) {
  list  
  |> do_filter(function, [])
  |> reverse()
}
fn do_filter(list: List(a), function: fn(a) -> Bool, acc: List(a)) -> List(a) {
  case list {
    [x, ..rest] ->
      case function(x) {
        True -> do_filter(rest, function, [x, ..acc])
        False -> do_filter(rest, function, acc)
      }
    [] -> acc
  }
}

pub fn length(list: List(a)) -> Int {
  do_length(list, 0)
}
fn do_length(list: List(a), acc: Int) -> Int {
  case list {
    [_, ..rest] -> do_length(rest, acc + 1)
    [] -> acc
  }
}

pub fn map(list: List(a), function: fn(a) -> b) -> List(b) {
  list
  |> do_map(function, [])
  |> reverse()
}
fn do_map(list: List(a), function: fn(a) -> b, acc: List(b)) -> List(b) {
  case list {
    [x, ..rest] -> do_map(rest, function, [function(x), ..acc])
    [] -> acc
  }
}

pub fn foldl(
  over list: List(a),
  from initial: b,
  with function: fn(b, a) -> b,
) -> b {
  case list {
    [] -> initial
    [x, ..rest] -> foldl(rest, function(initial, x), function)
  }
}

pub fn foldr(
  over list: List(a),
  from initial: b,
  with function: fn(b, a) -> b,
) -> b {
  foldl(reverse(list), initial, function)
}

pub fn reverse(list: List(a)) -> List(a) {
  do_reverse(list, [])
}
fn do_reverse(list: List(a), acc: List(a)) -> List(a) {
  case list {
    [x, ..rest] -> do_reverse(rest, [x, ..acc])
    [] -> acc
  }
}
