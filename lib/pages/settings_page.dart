import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/weather_provider.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<WeatherProvider>(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        children: [
          SwitchListTile(
            title: const Text('Dark Mode (Optional)'),
            value: provider.isDarkTheme,
            onChanged: (val) => provider.toggleTheme(),
          ),
          SwitchListTile(
            title: const Text('Use Metric Units (°C)'),
            subtitle: Text(provider.isMetric ? 'Celsius' : 'Fahrenheit'),
            value: provider.isMetric,
            onChanged: (val) => provider.toggleUnit(),
          ),
          const ListTile(
            title: Text('Language'),
            subtitle: Text('English (Default) - Optional Feature'),
          ),
        ],
      ),
    );
  }
}
