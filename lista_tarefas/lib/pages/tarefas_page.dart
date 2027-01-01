import 'package:material_ui/material_ui.dart';

import '../models/tarefa.dart';
import '../services/tarefa_storage.dart';
import '../widgets/item_tarefa.dart';

class TarefasPage extends StatefulWidget {
  const TarefasPage({super.key});

  @override
  State<TarefasPage> createState() => _TarefasPageState();
}

class _TarefasPageState extends State<TarefasPage> {
  final _storage = TarefaStorage();
  final _campo = TextEditingController();
  List<Tarefa> _tarefas = [];
  bool _carregando = true;

  @override
  void initState() {
    super.initState();
    _carregar();
  }

  @override
  void dispose() {
    _campo.dispose();
    super.dispose();
  }

  Future<void> _carregar() async {
    final tarefas = await _storage.carregar();
    if (!mounted) return;
    setState(() {
      _tarefas = tarefas;
      _carregando = false;
    });
  }

  void _atualizar(VoidCallback mudanca) {
    setState(mudanca);
    _storage.salvar(_tarefas);
  }

  void _adicionar() {
    final titulo = _campo.text.trim();
    if (titulo.isEmpty) return;
    _atualizar(() => _tarefas.add(Tarefa(titulo: titulo)));
    _campo.clear();
  }

  @override
  Widget build(BuildContext context) {
    if (_carregando) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Lista de tarefas')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              controller: _campo,
              onSubmitted: (_) => _adicionar(),
              decoration: InputDecoration(
                labelText: 'Nova tarefa',
                border: const OutlineInputBorder(),
                suffixIcon: IconButton(
                  tooltip: 'Adicionar',
                  icon: const Icon(Icons.add),
                  onPressed: _adicionar,
                ),
              ),
            ),
          ),
          Expanded(
            child: _tarefas.isEmpty
                ? const Center(child: Text('Nenhuma tarefa ainda.'))
                : ListView.builder(
                    itemCount: _tarefas.length,
                    itemBuilder: (context, i) {
                      final tarefa = _tarefas[i];
                      return ItemTarefa(
                        tarefa: tarefa,
                        onAlternar: () => _atualizar(
                          () => tarefa.concluida = !tarefa.concluida,
                        ),
                        onExcluir: () =>
                            _atualizar(() => _tarefas.removeAt(i)),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}