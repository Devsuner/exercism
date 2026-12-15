// Package weather provide a some weather.
package weather

// You should proved condition and location.
var (
	CurrentCondition string
	CurrentLocation  string
)

// Forecast need your city and condition return a weather.
func Forecast(city, condition string) string {
	CurrentLocation, CurrentCondition = city, condition
	return CurrentLocation + " - current weather condition: " + CurrentCondition
}
