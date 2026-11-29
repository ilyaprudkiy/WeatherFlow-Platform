import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:weather_app/feature/weather/presentation/weather_screen/home/home_weather_view_data.dart';
import 'package:weather_app/feature/weather/presentation/weather_screen/home/weather_home_view.dart';

HomeForecastPoint _hour(String label, String temp) {
  return HomeForecastPoint(
    label: label,
    temperature: temp,
    condition: 'Cloudy',
    iconCode: '04d',
  );
}

HomeForecastPoint _day(String label, String low, String high, String icon) {
  return HomeForecastPoint(
    label: label,
    temperature: high,
    low: low,
    condition: 'Forecast',
    iconCode: icon,
  );
}

HomeWeatherViewData _data({bool withPhoto = true, bool emptyForecast = false}) {
  return HomeWeatherViewData(
    city: 'New York, US',
    date: 'Sunday, Nov 29',
    temperature: '24°',
    condition: 'Broken clouds',
    feelsLike: '25°',
    high: '29°',
    low: '19°',
    wind: emptyForecast ? HomeWeatherViewData.unavailable : '6 km/h',
    humidity: emptyForecast ? HomeWeatherViewData.unavailable : '87%',
    uv: emptyForecast ? HomeWeatherViewData.unavailable : 'Low',
    hourly: emptyForecast
        ? const []
        : [
            _hour('Now', '24°'),
            _hour('13:00', '24°'),
            _hour('14:00', '25°'),
            _hour('15:00', '27°'),
            _hour('16:00', '29°'),
            _hour('17:00', '27°'),
            _hour('18:00', '25°'),
          ],
    daily: emptyForecast
        ? const []
        : [
            _day('Today', '19°', '29°', '04d'),
            _day('Mon', '17°', '23°', '10d'),
            _day('Tue', '18°', '26°', '02d'),
            _day('Wed', '20°', '29°', '01d'),
            _day('Thu', '18°', '24°', '10d'),
            _day('Fri', '16°', '22°', '04d'),
            _day('Sat', '17°', '25°', '02d'),
          ],
    photoAsset: withPhoto ? 'assets/cities/us/new_york/dusk.webp' : null,
    photoCredit: withPhoto ? 'Photo: Neil Cooper / Unsplash' : null,
  );
}

Future<void> _pumpHome(
  WidgetTester tester, {
  required Size size,
  required HomeWeatherViewData data,
  bool saved = false,
  VoidCallback? onToggleSaved,
  VoidCallback? onChooseCity,
  VoidCallback? onHourly,
  VoidCallback? onDaily,
  VoidCallback? onPhotoCredit,
}) async {
  await tester.binding.setSurfaceSize(size);
  await tester.pumpWidget(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MediaQuery(
        data: MediaQueryData(
          size: size,
          padding: const EdgeInsets.only(top: 47),
          textScaler: TextScaler.noScaling,
        ),
        child: RepaintBoundary(
          key: const Key('home-shot'),
          child: WeatherHomeView(
            data: data,
            isSaved: saved,
            onToggleSaved: onToggleSaved ?? () {},
            onChooseCity: onChooseCity ?? () {},
            onHourly: onHourly ?? () {},
            onDaily: onDaily ?? () {},
            onRefresh: () async {},
            onPhotoCredit: onPhotoCredit,
          ),
        ),
      ),
    ),
  );
  await tester.pump();
}

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  testWidgets('shows current conditions, hourly row, and seven days',
      (tester) async {
    await _pumpHome(
      tester,
      size: const Size(390, 844),
      data: _data(),
    );

    expect(find.text('New York, US'), findsOneWidget);
    expect(find.text('24°'), findsWidgets);
    expect(find.text('Broken clouds'), findsOneWidget);
    expect(find.text('Feels like 25°'), findsOneWidget);
    expect(find.text('6 km/h'), findsOneWidget);
    expect(find.text('87%'), findsOneWidget);
    expect(find.text('Low'), findsOneWidget);
    expect(find.text('Today'), findsOneWidget);
    expect(find.text('Sat'), findsOneWidget);
    expect(find.text('Photo: Neil Cooper / Unsplash'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('callbacks fire for city, save, and forecast headers',
      (tester) async {
    var saved = 0;
    var city = 0;
    var hourly = 0;
    var daily = 0;
    var credit = 0;

    await _pumpHome(
      tester,
      size: const Size(390, 844),
      data: _data(),
      onToggleSaved: () => saved++,
      onChooseCity: () => city++,
      onHourly: () => hourly++,
      onDaily: () => daily++,
      onPhotoCredit: () => credit++,
    );

    await tester.tap(find.byTooltip('Save city'));
    await tester.tap(find.text('New York, US'));
    await tester.tap(find.text('Hourly forecast'));
    await tester.ensureVisible(find.text('7-day forecast'));
    await tester.tap(find.text('7-day forecast'));
    await tester.ensureVisible(find.text('Photo: Neil Cooper / Unsplash'));
    await tester.tap(find.text('Photo: Neil Cooper / Unsplash'));
    await tester.pump();

    expect(saved, 1);
    expect(city, 1);
    expect(hourly, 1);
    expect(daily, 1);
    expect(credit, 1);
  });

  testWidgets('unavailable forecasts and a neutral backdrop omit the photo',
      (tester) async {
    await _pumpHome(
      tester,
      size: const Size(390, 844),
      data: _data(withPhoto: false, emptyForecast: true),
    );

    expect(find.text('Hourly forecast unavailable'), findsOneWidget);
    expect(find.text('Daily forecast unavailable'), findsOneWidget);
    expect(find.text(HomeWeatherViewData.unavailable), findsWidgets);
    expect(find.text('Photo: Neil Cooper / Unsplash'), findsNothing);
    expect(find.byType(Image), findsNothing);
  });

  testWidgets('lays out without overflow at 320dp', (tester) async {
    await _pumpHome(
      tester,
      size: const Size(320, 640),
      data: _data(),
    );

    expect(tester.takeException(), isNull);
    await tester.drag(
        find.byType(SingleChildScrollView), const Offset(0, -900));
    await tester.pump();
    expect(find.text('Sat'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
