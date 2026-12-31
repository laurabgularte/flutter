import 'package:material_ui/material_ui.dart';

import '../widgets/progresso_agua.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  static const int _meta = 2000;
  final List<int> _registros = [];

  int get _total => _registros.fold(0, (soma, ml) => soma + ml);

  void _adicionar(int ml) {
    setState(() => _registros.add(ml));
  }

  void _desfazer() {
    setState(() => _registros.removeLast());
  }

  void _zerar() {
    setState(() => _registros.clear());
  }

  @override
  Widget build(BuildContext context) {
    final vazio = _registros.isEmpty;

    return Scaffold(
      appBar: AppBar(title: const Text('Contador de água')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            ProgressoAgua(total: _total, meta: _meta),
            const SizedBox(height: 32),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                FilledButton(
                  onPressed: () => _adicionar(200),
                  child: const Text('+ 200 ml'),
                ),
                FilledButton(
                  onPressed: () => _adicionar(500),
                  child: const Text('+ 500 ml'),
                ),
                OutlinedButton(
                  onPressed: vazio ? null : _desfazer,
                  child: const Text('Desfazer'),
                ),
                TextButton(
                  onPressed: vazio ? null : _zerar,
                  child: const Text('Zerar'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}