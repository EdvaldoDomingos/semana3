// Exercício para verificar se um número é primo //
// Ecercicio para calcular a soma dos dígitos //

import 'package:flutter_test/flutter_test.dart';

bool isPrime(int number) {
  if (number <= 1) return false;
  if (number == 2) return true;

  if (number % 2 == 0) return false;

  for (int i = 3; i <= number ~/ 2; i += 2) {
    if (number % i == 0) {
      return false;
    }
  }

  return true;
}

int sumOfDigits(int number) {
  if (number < 0) {
    throw ArgumentError('Número deve ser não negativo.');
  }

  int sum = 0;
  int n = number;

  while (n > 0) {
    sum += n % 10;
    n ~/= 10;
  }

  return sum;
}

void main() {
  group('Testes de Número primo', () {
    test('Número primo 7', () {
      expect(isPrime(7), isTrue);
    });

    test('Número não primo 10', () {
      expect(isPrime(10), isFalse);
    });
  });

  group('Testes de Soma dos dígitos', () {
    test('Soma dos dígitos de 123', () {
      expect(sumOfDigits(123), equals(6));
    });

    test('Soma dos dígitos de -1', () {
      expect(() => sumOfDigits(-1), throwsArgumentError);
    });
  });
}
