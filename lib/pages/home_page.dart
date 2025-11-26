import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/weather_provider.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController _controller = TextEditingController();

  void _search(BuildContext context, String city) async {
    if (city.isEmpty) return;

    //API call
    await Provider.of<WeatherProvider>(context, listen: false).getWeather(city);

    if (context.mounted) {
      Navigator.pushNamed(context, '/details');
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<WeatherProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Weather Search'),
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite),
            onPressed: () => Navigator.pushNamed(context, '/favorites'),
          ),
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () => Navigator.pushNamed(context, '/settings'),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Search Bar
            TextField(
              controller: _controller,
              decoration: InputDecoration(
                labelText: 'Enter City Name',
                suffixIcon: IconButton(
                  icon: const Icon(Icons.search),
                  onPressed: () => _search(context, _controller.text),
                ),
                border: const OutlineInputBorder(),
              ),
              onSubmitted: (value) => _search(context, value),
            ),
            const SizedBox(height: 10),

            // GPS Button (Optional)
            ElevatedButton.icon(
              onPressed: () async {
                await provider.getWeatherByLocation();
                if (provider.weather != null && context.mounted) {
                  Navigator.pushNamed(context, '/details');
                }
              },
              icon: const Icon(Icons.location_on),
              label: const Text('Use Current Location'),
            ),

            const SizedBox(height: 20),

            // Search History (Optional)
            if (provider.searchHistory.isNotEmpty) ...[
              const Align(
                alignment: Alignment.centerLeft,
                child: Text('Recent Searches:'),
              ),
              Expanded(
                child: ListView.builder(
                  itemCount: provider.searchHistory.length,
                  itemBuilder: (context, index) {
                    final city = provider.searchHistory[index];
                    return ListTile(
                      title: Text(city),
                      leading: const Icon(Icons.history),
                      onTap: () => _search(context, city),
                    );
                  },
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
