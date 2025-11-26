import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../providers/weather_provider.dart';

class DetailsPage extends StatelessWidget {
  const DetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<WeatherProvider>(context);
    final weather = provider.weather;

    if (provider.isLoading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    if (provider.error.isNotEmpty) {
      return Scaffold(
        appBar: AppBar(title: const Text('Error')),
        body: Center(child: Text(provider.error)),
      );
    }

    if (weather == null) return const Scaffold();

    bool isFav = provider.favorites.contains(weather.cityName);

    // Calculate Local Time
    DateTime localTime = DateTime.now().toUtc().add(
      Duration(seconds: weather.timezone),
    );
    String formattedTime = DateFormat('hh:mm a').format(localTime);

    return Scaffold(
      appBar: AppBar(
        title: Text(weather.cityName),
        actions: [
          IconButton(
            icon: Icon(
              isFav ? Icons.favorite : Icons.favorite_border,
              color: isFav ? Colors.red : null,
            ),
            onPressed: () => provider.toggleFavorite(weather.cityName),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Icon
            Image.network(
              'https://openweathermap.org/img/wn/${weather.iconCode}@4x.png',
            ),

            // Temperature
            Text(
              '${weather.temperature.toStringAsFixed(1)}°',
              style: const TextStyle(fontSize: 60, fontWeight: FontWeight.bold),
            ),
            Text(weather.description, style: const TextStyle(fontSize: 24)),

            const SizedBox(height: 20),

            // Grid Details
            GridView.count(
              shrinkWrap: true,
              crossAxisCount: 2,
              childAspectRatio: 3,
              physics: const NeverScrollableScrollPhysics(),
              children: [
                _buildInfoTile('Feels Like', '${weather.feelsLike}°'),
                _buildInfoTile('Humidity', '${weather.humidity}%'),
                _buildInfoTile('Wind', '${weather.windSpeed}'),
                _buildInfoTile('Local Time', formattedTime),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoTile(String title, String value) {
    return Card(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(title, style: const TextStyle(color: Colors.grey)),
          Text(
            value,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}
