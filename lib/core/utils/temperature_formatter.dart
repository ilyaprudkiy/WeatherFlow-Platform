abstract final class TemperatureFormatter {
  static double toDisplay(double celsius, {required bool useCelsius}) {
    if (useCelsius) return celsius;
    return celsius * 9 / 5 + 32;
  }

  static String label(double celsius, {required bool useCelsius}) {
    return '${toDisplay(celsius, useCelsius: useCelsius).round()}°';
  }

  static String bare(double celsius, {required bool useCelsius}) {
    return '${toDisplay(celsius, useCelsius: useCelsius).round()}';
  }
}
