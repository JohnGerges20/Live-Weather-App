# 🌤️ Live Weather App

A Flutter application that displays live weather information for five different cities using **Riverpod** for state management and **Dio** for API requests.

## 📱 Screenshots

<table>
  <tr>
    <td align="center"><b>Loading State</b></td>
    <td align="center"><b>Weather Data</b></td>
    <td align="center"><b>Error State</b></td>
  </tr>
  <tr>
    <td><img src="Image/Loading.png" width="220" /></td>
    <td><img src="Image/Weather%20Data.png" width="220" /></td>
    <td><img src="Image/Error.png" width="220" /></td>
  </tr>
</table>

## ✨ Features

- Display live temperature and wind speed.
- Support for five cities:
  - Cairo
  - Amman
  - Riyadh
  - Dubai
  - London
- Switch between cities dynamically.
- Refresh weather data.
- Loading and error states.
- Weather icons based on temperature.
- Clean code structure using separate models, providers, repositories, and screens.

## 🛠️ Technologies Used

- Flutter
- Dart
- Riverpod (`flutter_riverpod`)
- Dio
- Open-Meteo API

## 🌐 Weather API

This application uses the [Open-Meteo API](https://open-meteo.com/) to retrieve current weather information.

No API key is required.

## 📂 Project Structure

```text
lib/
├── main.dart
├── models/
│   ├── city.dart
│   └── weather.dart
├── providers/
│   ├── city_provider.dart
│   ├── dio_provider.dart
│   ├── weather_provider.dart
│   └── weather_repo_provider.dart
├── repo/
│   └── weather_repo.dart
└── screens/
    └── weather_screen.dart

Image/
├── Error.png
├── Loading.png
└── Weather Data.png
```

## 🚀 Getting Started

1. Clone the repository:

```bash
git clone https://github.com/JohnGerges20/Live-Weather-App.git
```

2. Navigate to the project directory:

```bash
cd Live-Weather-App
```

3. Install dependencies:

```bash
flutter pub get
```

4. Run the application:

```bash
flutter run
```

## 👨‍💻 Author

**John Gerges**

📧 Email: johngwanes@gmail.com

🔗 LinkedIn: https://www.linkedin.com/in/john-gerges-a59592336/

---
