// Please define the TreasureChest generic custom type

pub type TreasureChest(a) {
  TreasureChest(String, a)
}

// Please define the UnlockResult generic custom type
pub type UnlockResult(a) {
  UnlockResult(a)
  Unlocked(a)
  WrongPassword
}

pub fn get_treasure(
  chest: TreasureChest(treasure),
  password: String,
) -> UnlockResult(treasure) {
  case chest {
    TreasureChest(name, value) if name == password -> {
      Unlocked(value)
    }
    _ -> WrongPassword
  }
}
