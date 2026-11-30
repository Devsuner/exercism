import gleam/int

// TODO: please define the 'Coach' type
pub type Coach {
  Coach(name: String, former_player: Bool)
}

// TODO: please define the 'Stats' type
pub type Stats {
  Stats(wins: Int, losses: Int)
}

// TODO: please define the 'Team' type
pub type Team {
  Team(name: String, coach: Coach, stats: Stats)
}

pub fn create_coach(name: String, former_player: Bool) -> Coach {
  Coach(name: name, former_player: former_player)
}

pub fn create_stats(wins: Int, losses: Int) -> Stats {
  Stats(wins: wins, losses: losses)
}

pub fn create_team(name: String, coach: Coach, stats: Stats) -> Team {
  Team(name: name, coach: coach, stats: stats)
}

pub fn replace_coach(team: Team, coach: Coach) -> Team {
  Team(name: team.name, coach: coach, stats: team.stats)
}

pub fn is_same_team(home_team: Team, away_team: Team) -> Bool {
  case home_team, away_team {
    Team(name1, coach: Coach(coach_name1, _), stats: Stats(wins1, losses1)),
      Team(name2, coach: Coach(coach_name2, _), stats: Stats(wins2, losses2))
    -> {
      name1 == name2
      && coach_name1 == coach_name2
      && wins1 == wins2
      && losses1 == losses2
    }
  }
}

pub fn root_for_team(team: Team) -> Bool {
  case team {
    Team(
      name: name,
      coach: Coach(coach_name, is_player),
      stats: Stats(wins: wins, losses: losses),
    ) -> {
      case name, coach_name, is_player, wins, losses {
        "Chicago Bulls", _, _, _, _ -> True
        _, "Gregg Popovich", _, _, _ -> True
        _, _, True, _, _ -> True
        _, _, _, cout, _ if cout >= 60 -> True
        _, _, _, win_count, losses_count if losses_count > win_count -> True
        _, _, _, _, _ -> False
      }
    }
  }
}
