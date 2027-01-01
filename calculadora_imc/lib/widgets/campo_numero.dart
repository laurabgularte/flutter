import 'package:material_ui/material_ui.dart';

import '../models/imc.dart';

class CampoNumero extends StatelessWidget {
  const CampoNumero({super.key, required this.rotulo, required this.controller});

  final String rotulo;
  final TextEditingController controller;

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
        if (numero == null || numero <= 0) {
          return 'Digite um número maior que zero';
        }
        return null;
      },
    );
  }
}