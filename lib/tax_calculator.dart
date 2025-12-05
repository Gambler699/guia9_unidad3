// lib/tax_calculator.dart

class TaxCalculator {
  // IGV es 18%
  static const double IGV_RATE = 0.18;

  // Calcula el impuesto total para una lista de precios
  double calculateIGV(List<double> prices) {
    double totalTax = 0;

    for (var price in prices) {
      totalTax += price * IGV_RATE;
    }

    return totalTax;
  }
}
