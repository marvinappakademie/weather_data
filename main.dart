void main() {
  List<Map<String, double?>> weatherData = [
    {'temp': 5.3, 'rain': 0.9, 'wind': null},
    {'temp': 4.5, 'rain': null, 'wind': 16.8},
    {'temp': null, 'rain': 3.8, 'wind': null},
  ];

List<double> temps = [];

for (var day in weatherData) {
  var temp = day['temp'];
  if (temp != null) {
    temps.add(temp);
  }
}

double avgTemp = 0.0;
if (temps.isNotEmpty) {
  avgTemp = temps.reduce((a, b) => a + b) / temps.length;
}

print('Durchschnittstemperatur: $avgTemp °C');

List<double> rainFall = [];
for(var day in weatherData) {
  var rain = day['rain'];
  if(rain != null) {
    rainFall.add(rain);
  }
}

double avgRain = 0.0; 
if (rainFall.isNotEmpty) {
  avgRain = rainFall.reduce((a, b) => a + b) / rainFall.length;
}
print('Durchschnittliche Regenmenge: $avgRain mm');

List<double> windSpeed = [];
for(var day in weatherData) {
  var wind = day['wind'];
  if(wind != null) { 
    windSpeed.add(wind);
  }
}

double avgWind = 0.0;
if(windSpeed.isNotEmpty) {
  avgWind = windSpeed.reduce((a, b) => a + b) / windSpeed.length;
}

print('Durchschnittliche Windgeschwindigkeit: $avgWind km/h');

}