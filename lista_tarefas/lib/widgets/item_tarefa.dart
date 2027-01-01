import 'package:material_ui/material_ui.dart';

import '../models/tarefa.dart';

class ItemTarefa extends StatelessWidget {
  const ItemTarefa({
    super.key,
    required this.tarefa,
    required this.onAlternar,
    required this.onExcluir,
  });

  final Tarefa tarefa;
  final VoidCallback onAlternar;
  final VoidCallback onExcluir;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Checkbox(
        value: tarefa.concluida,
        onChanged: (_) => onAlternar(),
      ),
      title: Text(
        tarefa.titulo,
        style: tarefa.concluida
            ? const TextStyle(decoration: TextDecoration.lineThrough)
            : null,
      ),
      trailing: IconButton(
        tooltip: 'Excluir',
        icon: const Icon(Icons.delete),
        onPressed: onExcluir,
      ),
    );
  }
}