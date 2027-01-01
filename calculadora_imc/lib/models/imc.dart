double calcularImc(double pesoKg, double alturaCm) {
  final alturaM = alturaCm / 100;
  return pesoKg / (alturaM * alturaM);
}

String classificarImc(double imc) {
  if (imc < 18.5) return 'Abaixo do peso';
  if (imc < 25) return 'Peso normal';
  if (imc < 30) return 'Sobrepeso';
  return 'Obesidade';
}

double? lerNumero(String? texto) {
  return double.tryParse((texto ?? '').trim().replaceAll(',', '.'));
}