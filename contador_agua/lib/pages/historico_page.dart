import 'package:material_ui/material_ui.dart';

class HistoricoPage extends StatelessWidget {
  const HistoricoPage({super.key, required this.historico, required this.meta});

  final Map<String, List<int>> historico;
  final int meta;

  @override
  Widget build(BuildContext context) {
    final dias = historico.keys.toList()..sort((a, b) => b.compareTo(a));

    return Scaffold(
      appBar: AppBar(title: const Text('Histórico')),
      body: dias.isEmpty
          ? const Center(child: Text('Nenhum registro ainda.'))
          : ListView.builder(
              itemCount: dias.length,
              itemBuilder: (context, i) {
                final total = historico[dias[i]]!.fold(0, (s, ml) => s + ml);
                final data = dias[i].split('-').reversed.join('/');

                return ListTile(
                  title: Text(data),
                  subtitle: Text('$total ml'),
                  trailing: total >= meta ? const Icon(Icons.check) : null,
                );
              },
            ),
    );
  }
}