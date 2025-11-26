# Flutter Weather App 🌦️

A multi-page Flutter mobile application that retrieves and displays real-time weather data using the **OpenWeatherMap API**. The app demonstrates REST API integration, state management (Provider), and clean architecture.

## ✨ Features
*   **Search:** Search for weather by city name.
*   **Real-time Data:** Displays temperature, humidity, wind speed, and "feels like" temp.
*   **Favorites:** Save and manage favorite cities locally.
*   **Settings:** Toggle between Metric (°C) and Imperial (°F) units.
*   **Dark Mode:** Switch between Light and Dark themes.
*   **GPS:** Use current location to fetch weather data.
*   **State Management:** Built using `Provider`.

## 🚀 Setup Steps

1.  **Clone the repository:**
    ```bash
    git clone [YOUR_REPOSITORY_LINK_HERE]
    cd weather_app
    ```

2.  **Install dependencies:**
    ```bash
    flutter pub get
    ```

3.  **Setup API Key:**
    *   Get your free API key from [OpenWeatherMap](https://openweathermap.org/api).
    *   Go to `lib/utils/constants.dart`.
    *   Replace `'YOUR_API_KEY'` with your actual key:
        ```dart
        class Constants {
          static const String apiKey = 'PASTE_YOUR_KEY_HERE';
          static const String baseUrl = 'https://api.openweathermap.org/data/2.5/weather';
        }
        ```

4.  **Run the App:**
    ```bash
    flutter run
    ```
## 📸 Screenshots

| Home Screen | Details Screen |
|:---:|:---:|
| ![Home](screenshots/home.png) | ![Details](screenshots/details.png) |

| Favorites | Settings |
|:---:|:---:|
| ![Favorites](screenshots/favorites.png) | ![Settings](screenshots/settings.png) |