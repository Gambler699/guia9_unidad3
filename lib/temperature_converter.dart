// lib/temperature_converter.dart

class TemperatureConverter {
  // Conversión de Celsius a Fahrenheit: F = C * 9/5 + 32
  double celsiumToFahrenheit(double celsius) {
    return (celsius * (9 / 5)) + 32;
  }

  // Conversión de Fahrenheit a Celsius: C = (F - 32) * 5/9
  double fahrenheitToCelsium(double fahrenheit) {
    return (fahrenheit - 32) * (5 / 9);
  }
}
