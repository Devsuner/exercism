import gleam/int
import gleam/option.{type Option, None, Some}

pub type Player {
  Player(name: Option(String), level: Int, health: Int, mana: Option(Int))
}

pub fn introduce(player: Player) -> String {
  case player.name {
    Some(name) -> name
    None -> "Mighty Magician"
  }
}

pub fn revive(player: Player) -> Option(Player) {
  case player.level, player.health, player.mana {
    _, health, _ if health > 0 -> None
    level, _, _ -> {
      case level {
        i if i < 10 -> Some(Player(..player, health: 100))
        _ -> Some(Player(..player, health: 100, mana: Some(100)))
      }
    }
  }
}

pub fn cast_spell(player: Player, cost: Int) -> #(Player, Int) {
  case player.mana {
    Some(mana) if mana >= cost -> #(
      Player(..player, mana: Some(mana - cost)),
      2 * cost,
    )

    Some(mana) if mana < cost -> #(player, 0)

    None -> {
      let health = int.max(0, player.health - cost)
      #(Player(..player, health: health), 0)
    }

    _ -> #(player, 0)
  }
}
