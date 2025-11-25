/// Clase de utilidades con funciones de validación y transformación
/// Desarrollada para el Examen Práctico de CI/CD - Auditoría de Sistemas
/// Autor: Erick Yoel Ayma Choque
/// Proyecto: VanguardMoney

class Validator {
  /// 1. Validar Email
  /// Recibe un string y retorna true si contiene "@" y ".", de lo contrario false.
  static bool isValidEmail(String email) {
    return email.contains('@') && email.contains('.');
  }

  /// 2. Seguridad Contraseña
  /// Recibe un string y retorna true si la longitud es mayor a 6 caracteres.
  static bool isSecurePassword(String password) {
    return password.length > 6;
  }

  /// 3. Calculadora Descuento
  /// Recibe precio y % descuento. Retorna el precio final calculado.
  static double calculateDiscount(double price, double discountPercent) {
    if (price < 0 || discountPercent < 0) {
      return price;
    }
    double discount = price * (discountPercent / 100);
    return price - discount;
  }

  /// 4. Rango Válido
  /// Recibe un número y retorna true si está entre 1 y 10 (inclusive).
  static bool isInValidRange(int number) {
    return number >= 1 && number <= 10;
  }

  /// 5. Texto a Mayúsculas
  /// Recibe un texto y lo retorna totalmente capitalizado (en mayúsculas).
  static String toUpperCaseText(String text) {
    return text.toUpperCase();
  }
}
