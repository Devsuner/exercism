package birdwatcher

// TotalBirdCount return the total bird count by summing
// the individual day's counts.
func TotalBirdCount(birdsPerDay []int) int {
	sum := 0
	for i := 0; i < len(birdsPerDay); i += 1 {
		sum += birdsPerDay[i]
	}
	return sum
}

// BirdsInWeek returns the total bird count by summing
// only the items belonging to the given week.
func BirdsInWeek(birdsPerDay []int, week int) int {
	weekday := birdsPerDay[(week-1)*7:]
	sum := 0
	for i := 0; i < 7; i++ {
		sum += weekday[i]
	}
	return sum
}

// FixBirdCountLog returns the bird counts after correcting
// the bird counts for alternate days.
func FixBirdCountLog(birdsPerDay []int) []int {
	isIn := true
	for i := 0; i < len(birdsPerDay); i += 1 {
		if isIn {
			birdsPerDay[i] = birdsPerDay[i] + 1
		}

		isIn = !isIn
	}
	return birdsPerDay
}
