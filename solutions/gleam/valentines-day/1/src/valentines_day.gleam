pub type Approval {
  Yes
  No
  Maybe
}

pub type Cuisine {
  Korean
  Turkish
}

pub type Genre {
  Crime
  Horror
  Romance
  Thriller
}

pub type Activity {
  BoardGame
  Chill
  Movie(Genre)
  Restaurant(Cuisine)
  Walk(Int)
}

pub fn rate_activity(activity: Activity) -> Approval {
  case activity {
    BoardGame -> No
    Chill -> No
    Movie(movie) -> case movie {
      Romance -> Yes
      _ -> No
    }
    Restaurant(cuisine) -> case cuisine {
      Korean -> Yes
      Turkish -> Maybe
    }
    Walk(kilometers) -> case kilometers {
      x if x > 11 -> Yes
      x if x > 6 -> Maybe
      _ -> No
    }
  }
}
