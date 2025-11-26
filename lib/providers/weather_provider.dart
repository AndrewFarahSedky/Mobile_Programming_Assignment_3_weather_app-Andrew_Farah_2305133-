import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/weather_model.dart';
import '../services/weather_service.dart';

class WeatherProvider with ChangeNotifier {
  final WeatherService _service = WeatherService();

  WeatherModel? _weather;
  bool _isLoading = false;
  String _error = '';

  // Settings
  bool _isDarkTheme = false;
  bool _isMetric = true; // true = Celsius, false = Fahrenheit
  List<String> _favorites = [];
  List<String> _searchHistory = []; // Optional: Search History

  WeatherModel? get weather => _weather;
  bool get isLoading => _isLoading;
  String get error => _error;
  bool get isDarkTheme => _isDarkTheme;
  bool get isMetric => _isMetric;
  List<String> get favorites => _favorites;
  List<String> get searchHistory => _searchHistory;

  // Constructor to load saved data
  WeatherProvider() {
    loadPreferences();
  }

  // Fetch Weather by City
  Future<void> getWeather(String city) async {
    _isLoading = true;
    _error = '';
    notifyListeners();

    try {
      String unit = _isMetric ? 'metric' : 'imperial';
      _weather = await _service.fetchWeatherByCity(city, unit);
      _addToHistory(city);
    } catch (e) {
      _error = 'Could not fetch weather. Check city name or internet.';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Fetch Weather by GPS (Optional)
  Future<void> getWeatherByLocation() async {
    _isLoading = true;
    _error = '';
    notifyListeners();

    try {
      // Check permissions
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }

      if (permission == LocationPermission.whileInUse ||
          permission == LocationPermission.always) {
        Position position = await Geolocator.getCurrentPosition(
          desiredAccuracy: LocationAccuracy.high,
        );
        String unit = _isMetric ? 'metric' : 'imperial';
        _weather = await _service.fetchWeatherByLocation(
          position.latitude,
          position.longitude,
          unit,
        );
      } else {
        _error = "Location permission denied";
      }
    } catch (e) {
      _error = "Error fetching location weather";
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Settings Logic
  void toggleTheme() {
    _isDarkTheme = !_isDarkTheme;
    _savePreferences();
    notifyListeners();
  }

  void toggleUnit() {
    _isMetric = !_isMetric;
    // If we have weather data displayed, refetch it with new unit
    if (_weather != null) {
      getWeather(_weather!.cityName);
    }
    _savePreferences();
    notifyListeners();
  }

  // Favorites Logic
  void toggleFavorite(String city) {
    if (_favorites.contains(city)) {
      _favorites.remove(city);
    } else {
      _favorites.add(city);
    }
    _savePreferences();
    notifyListeners();
  }

  // Search History Logic (Optional)
  void _addToHistory(String city) {
    if (!_searchHistory.contains(city)) {
      _searchHistory.insert(0, city);
      if (_searchHistory.length > 5) {
        _searchHistory.removeLast(); // Keep only last 5
      } // Keep only last 5
      _savePreferences();
    }
  }

  // Local Storage (SharedPreferences)
  Future<void> loadPreferences() async {
    final prefs = await SharedPreferences.getInstance();
    _isDarkTheme = prefs.getBool('isDarkTheme') ?? false;
    _isMetric = prefs.getBool('isMetric') ?? true;
    _favorites = prefs.getStringList('favorites') ?? [];
    _searchHistory = prefs.getStringList('history') ?? [];
    notifyListeners();
  }

  Future<void> _savePreferences() async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setBool('isDarkTheme', _isDarkTheme);
    prefs.setBool('isMetric', _isMetric);
    prefs.setStringList('favorites', _favorites);
    prefs.setStringList('history', _searchHistory);
  }
}
