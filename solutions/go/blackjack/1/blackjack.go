package blackjack

// ParseCard returns the integer value of a card following blackjack ruleset.
// ace	11	eight	8
// two	2	nine	9
// three	3	ten	10
// four	4	jack	10
// five	5	queen	10
// six	6	king	10
// seven	7	other	0
func ParseCard(card string) int {
	switch card {
	case "ace":
		return 11
	case "two":
		return 2
	case "three":
		return 3
	case "four":
		return 4
	case "five":
		return 5
	case "six":
		return 6
	case "seven":
		return 7
	case "eight":
		return 8
	case "nine":
		return 9
	case "ten", "jack", "queen", "king":
		return 10
	default:
		return 0
	}
}

// FirstTurn returns the decision for the first turn, given two cards of the
// player and one card of the dealer.
func FirstTurn(card1, card2, dealerCard string) string {
	if card1 == "ace" && card2 == "ace" {
		return "P"
	}

	total := ParseCard(card1) + ParseCard(card2)
	dealerVal := ParseCard(dealerCard)

	switch {
	case total == 21:
		if dealerVal < 10 {
			return "W"
		}
		return "S"
	case total >= 17 && total <= 20:
		return "S"
	case total >= 12 && total <= 16:
		if dealerVal >= 7 {
			return "H"
		}
		return "S"
	default:
		return "H"
	}
}
