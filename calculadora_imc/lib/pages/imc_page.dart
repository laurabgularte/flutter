import 'package:material_ui/material_ui.dart';

import '../models/imc.dart';
import '../widgets/campo_numero.dart';

class ImcPage extends StatefulWidget {
  const ImcPage({super.key});

  @override
  State<ImcPage> createState() => _ImcPageState();
}

class _ImcPageState extends State<ImcPage> {
  final _formKey = GlobalKey<FormState>();
  final _peso = TextEditingController();
  final _altura = TextEditingController();
  double? _imc;

  void _calcular() {
    if (!_formKey.currentState!.validate()) {
      setState(() => _imc = null);
      return;
    }
    setState(() {
      _imc = calcularImc(lerNumero(_peso.text)!, lerNumero(_altura.text)!);
    });
  }

  void _limpar() {
    _formKey.currentState!.reset();
    _peso.clear();
    _altura.clear();
    setState(() => _imc = null);
  }

  @override
  void dispose() {
    _peso.dispose();
    _altura.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final imc = _imc;

    return Scaffold(
      appBar: AppBar(title: const Text('Calculadora de IMC')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
                            CampoNumero(
                rotulo: 'Peso (kg)',
                controller: _peso,
                minimo: 2,
                maximo: 500,
              ),
              const SizedBox(height: 16),
              CampoNumero(
                rotulo: 'Altura (cm)',
                controller: _altura,
                minimo: 50,
                maximo: 250,
              ),
              FilledButton(onPressed: _calcular, child: const Text('Calcular')),
              TextButton(onPressed: _limpar, child: const Text('Limpar')),
              if (imc != null) ...[
                const SizedBox(height: 24),
                Text(
                  imc.toStringAsFixed(1).replaceAll('.', ','),
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.displayMedium,
                ),
                Text(classificarImc(imc), textAlign: TextAlign.center),
                const SizedBox(height: 8),
                const Text(
                  'Referência para adultos. Não substitui avaliação profissional.',
                  textAlign: TextAlign.center,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}