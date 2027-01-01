import 'package:calculadora_imc/models/imc.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('classifica os limites de cada faixa', () {
    expect(classificarImc(18.4), 'Abaixo do peso');
    expect(classificarImc(18.5), 'Peso normal');
    expect(classificarImc(24.9), 'Peso normal');
    expect(classificarImc(25), 'Sobrepeso');
    expect(classificarImc(29.9), 'Sobrepeso');
    expect(classificarImc(30), 'Obesidade');
  });

  test('lê números com vírgula ou ponto', () {
    expect(lerNumero('70,5'), 70.5);
    expect(lerNumero('70.5'), 70.5);
    expect(lerNumero(' 70 '), 70);
  });

  test('recusa texto inválido', () {
    expect(lerNumero('abc'), isNull);
    expect(lerNumero(''), isNull);
    expect(lerNumero(null), isNull);
  });
}