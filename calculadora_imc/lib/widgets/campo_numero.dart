import 'package:material_ui/material_ui.dart';

import '../models/imc.dart';

class CampoNumero extends StatelessWidget {
  const CampoNumero({
    super.key,
    required this.rotulo,
    required this.controller,
    required this.minimo,
    required this.maximo,
  });

  final String rotulo;
  final TextEditingController controller;
  final int minimo;
  final int maximo;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      decoration: InputDecoration(
        labelText: rotulo,
        border: const OutlineInputBorder(),
      ),
      validator: (valor) {
        final numero = lerNumero(valor);
        if (numero == null || numero < minimo || numero > maximo) {
          return 'Digite um valor entre $minimo e $maximo';
        }
        return null;
      },
    );
  }
}