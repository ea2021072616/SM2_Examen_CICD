import 'package:flutter_test/flutter_test.dart';
import 'package:vanguardmoney/core/utils/validator.dart';

/// Tests Unitarios para la clase Validator
/// Examen Práctico de CI/CD - Auditoría de Sistemas
/// Autor: Erick Yoel Ayma Choque

void main() {
  group('Validator Tests', () {
    // =====================================================
    // TEST 1: Validar Email
    // =====================================================
    group('isValidEmail', () {
      test('debe retornar true para un email válido con @ y .', () {
        expect(Validator.isValidEmail('test@example.com'), true);
      });

      test('debe retornar false para un email sin @', () {
        expect(Validator.isValidEmail('testexample.com'), false);
      });

      test('debe retornar false para un email sin .', () {
        expect(Validator.isValidEmail('test@examplecom'), false);
      });

      test('debe retornar false para un string vacío', () {
        expect(Validator.isValidEmail(''), false);
      });
    });

    // =====================================================
    // TEST 2: Seguridad Contraseña
    // =====================================================
    group('isSecurePassword', () {
      test('debe retornar true para contraseña mayor a 6 caracteres', () {
        expect(Validator.isSecurePassword('password123'), true);
      });

      test('debe retornar false para contraseña de exactamente 6 caracteres', () {
        expect(Validator.isSecurePassword('123456'), false);
      });

      test('debe retornar false para contraseña menor a 6 caracteres', () {
        expect(Validator.isSecurePassword('12345'), false);
      });

      test('debe retornar false para contraseña vacía', () {
        expect(Validator.isSecurePassword(''), false);
      });
    });

    // =====================================================
    // TEST 3: Calculadora Descuento
    // =====================================================
    group('calculateDiscount', () {
      test('debe calcular correctamente el precio con 10% de descuento', () {
        expect(Validator.calculateDiscount(100, 10), 90.0);
      });

      test('debe calcular correctamente el precio con 50% de descuento', () {
        expect(Validator.calculateDiscount(200, 50), 100.0);
      });

      test('debe retornar el mismo precio con 0% de descuento', () {
        expect(Validator.calculateDiscount(100, 0), 100.0);
      });

      test('debe retornar 0 con 100% de descuento', () {
        expect(Validator.calculateDiscount(100, 100), 0.0);
      });
    });

    // =====================================================
    // TEST 4: Rango Válido
    // =====================================================
    group('isInValidRange', () {
      test('debe retornar true para número 1 (límite inferior)', () {
        expect(Validator.isInValidRange(1), true);
      });

      test('debe retornar true para número 10 (límite superior)', () {
        expect(Validator.isInValidRange(10), true);
      });

      test('debe retornar true para número 5 (dentro del rango)', () {
        expect(Validator.isInValidRange(5), true);
      });

      test('debe retornar false para número 0 (fuera del rango)', () {
        expect(Validator.isInValidRange(0), false);
      });

      test('debe retornar false para número 11 (fuera del rango)', () {
        expect(Validator.isInValidRange(11), false);
      });
    });

    // =====================================================
    // TEST 5: Texto a Mayúsculas
    // =====================================================
    group('toUpperCaseText', () {
      test('debe convertir texto en minúsculas a mayúsculas', () {
        expect(Validator.toUpperCaseText('hola mundo'), 'HOLA MUNDO');
      });

      test('debe mantener texto ya en mayúsculas', () {
        expect(Validator.toUpperCaseText('HOLA'), 'HOLA');
      });

      test('debe convertir texto mixto a mayúsculas', () {
        expect(Validator.toUpperCaseText('HoLa MuNdO'), 'HOLA MUNDO');
      });

      test('debe retornar string vacío para entrada vacía', () {
        expect(Validator.toUpperCaseText(''), '');
      });
    });
  });
}
