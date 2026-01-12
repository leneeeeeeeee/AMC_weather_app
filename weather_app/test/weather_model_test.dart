import 'dart:convert';
import 'package:flutter_test/flutter_test.dart';
import 'package:weather_app/models/weather.dart';

void main() {
  group('Weather Model Tests', () {
    test('should create a valid Weather instance from OpenWeatherMap JSON (Manila)', () {
      // 1. Arrange: Create a realistic sample JSON from OpenWeatherMap for Manila
      final Map<String, dynamic> jsonResponse = {
        "cord": {"lon": 120.9822, "lat": 14.6042},
        "weather": [
          {
            "id": 803,
            "main": "Clouds",
            "description": "broken clouds",
            "icon": "04d"
          }
        ],
        "base": "stations",
        "main": {
          "temp": 31.02,
          "feels_like": 35.84,
          "temp_min": 30.06,
          "temp_max": 32.15,
          "pressure": 1010,
          "humidity": 62
        },
        "visibility": 10000,
        "wind": {"speed": 4.63, "deg": 70},
        "clouds": {"all": 75},
        "dt": 1705051200,
        "sys": {
          "type": 2,
          "id": 2008234,
          "country": "PH",
          "sunrise": 1705011915,
          "sunset": 1705052445
        },
        "timezone": 28800,
        "id": 1701668,
        "name": "Manila",
        "cod": 200
      };

      // 2. Act: Call the fromJson factory
      final weather = Weather.fromJson(jsonResponse);

      // 3. Assert: Check that the fields are parsed correctly
      // Note: Adjust the property names (cityName, temperature, etc.)
      // to match exactly what you defined in your models/weather.dart file.
      expect(weather.cityName, 'Manila');
      expect(weather.temperature, 31.02);
      expect(weather.mainCondition, 'Clouds');

      // Optional: Add more assertions based on your model's fields
      // expect(weather.humidity, 62);
      // expect(weather.description, 'broken clouds');
    });

    test('should handle missing or null data gracefully if applicable', () {
      // This is a common test to ensure your app doesn't crash on weird API responses
      final Map<String, dynamic> incompleteJson = {
        "name": "Manila",
        "main": {"temp": 0.0},
        "weather": [
          {"main": "Clear"}
        ]
      };

      final weather = Weather.fromJson(incompleteJson);
      expect(weather.cityName, 'Manila');
      expect(weather.temperature, 0.0);
    });
  });
}