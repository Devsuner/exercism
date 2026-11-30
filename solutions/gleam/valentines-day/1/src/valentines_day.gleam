// TODO: please define the 'Approval' custom type

// TODO: please define the 'Cuisine' custom type

// TODO: please define the 'Genre' custom type

// TODO: please define the 'Activity' custom type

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
  Genre
  Restaurant(Cuisine)
  Walk(Int)
}

pub fn rate_activity(activity: Activity) -> Approval {
  case activity {
    BoardGame -> No
    Chill -> No
    Movie(value) -> {
      case value {
        Romance -> Yes
        _ -> No
      }
    }
    Restaurant(value) -> {
      case value {
        Korean -> Yes
        _ -> Maybe
      }
    }
    Walk(length) -> {
      case length {
        i if i > 11 -> Yes
        i if i > 6 -> Maybe
        _ -> No
      }
    }
    _ -> No
  }
}
