# weather_app

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

## Weather API

This app uses the WeatherAPI service to fetch current weather data.

- API provider: WeatherAPI.com
- Endpoint: `https://api.weatherapi.com/v1/current.json`
- Query parameters:
  - `key`: your WeatherAPI API key
  - `q`: city name (for example `Yangon`)
  - `aqi`: air quality indicator (`yes` or `no`)

The app loads the API key from a local `.env` file, so the secret key is not stored in source control.

## Environment Configuration

Create a `.env` file in the project root with the following content:

```text
WEATHER_API_KEY=your_api_key_here
```

A sample environment file is provided as `.env.example`.

## Notes

- Do not commit your `.env` file to git.
- The `.gitignore` has been updated to ignore `.env`.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
