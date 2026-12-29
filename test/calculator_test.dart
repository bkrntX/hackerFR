import 'package:flutter_test/flutter_test.dart';
import 'package:my_first_app/calculator.dart';

void main() {
  group('Test case for calculation', () {
    test('GIVEN two positive numbers WHEN add THEN return sum', () {
      // GIVEN
      final calculator = Calculator();

      // WHEN
      final result = calculator.add(10, 20);

      // THEN
      expect(result, 30);
    });

    test('GIVEN a negative number WHEN add THEN return sum', () {
      final calculator = Calculator();

      final result = calculator.add(10, -5);

      expect(result, 5);
    });

    test('GIVEN two zeros WHEN add THEN return zero', () {
      final calculator = Calculator();

      final result = calculator.add(0, 0);

      expect(result, 0);
    });
  });
}