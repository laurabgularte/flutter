import 'package:material_ui/material_ui.dart';

import '../services/agua_storage.dart';
import '../widgets/progresso_agua.dart';
import 'historico_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _storage = AguaStorage();
  late final AppLifecycleListener _listener;

  Map<String, List<int>> _historico = {};
  int _meta = 2000;
  bool _carregando = true;

  String get _hoje => chaveDoDia(DateTime.now());
  List<int> get _registros => _historico[_hoje] ?? [];
  int get _total => _registros.fold(0, (soma, ml) => soma + ml);

  @override
  void initState() {
    super.initState();
    // Atualiza a tela quando o app volta, caso o dia tenha mudado.
    _listener = AppLifecycleListener(onResume: () => setState(() {}));
    _carregar();
  }

  @override
  void dispose() {
    _listener.dispose();
    super.dispose();
  }

  Future<void> _carregar() async {
    final historico = await _storage.carregarHistorico();
    final meta = await _storage.carregarMeta();
    if (!mounted) return;
    setState(() {
      _historico = historico;
      _meta = meta;
      _carregando = false;
    });
  }

  void _adicionar(int ml) {
    setState(() => _historico.putIfAbsent(_hoje, () => []).add(ml));
    _storage.salvarHistorico(_historico);
  }

  void _desfazer() {
    setState(() {
      final lista = _historico[_hoje];
      if (lista == null) return;
      lista.removeLast();
      if (lista.isEmpty) _historico.remove(_hoje);
    });
    _storage.salvarHistorico(_historico);
  }

    Future<void> _zerar() async {
    final confirmou = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Zerar o dia?'),
        content: const Text('Os registros de hoje serão apagados.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Apagar'),
          ),
        ],
      ),
    );

    if (!mounted || confirmou != true) return;
    setState(() => _historico.remove(_hoje));
    await _storage.salvarHistorico(_historico);
  }

   Future<void> _alterarMeta() async {
    final formKey = GlobalKey<FormState>();
    var texto = '$_meta';

    final novaMeta = await showDialog<int>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Meta diária (ml)'),
        content: Form(
          key: formKey,
          child: TextFormField(
            initialValue: texto,
            keyboardType: TextInputType.number,
            onChanged: (valor) => texto = valor,
            validator: (valor) {
              final meta = int.tryParse(valor ?? '');
              if (meta == null || meta <= 0) {
                return 'Digite um número maior que zero';
              }
              return null;
            },
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () {
              if (formKey.currentState!.validate()) {
                Navigator.pop(context, int.parse(texto));
              }
            },
            child: const Text('Salvar'),
          ),
        ],
      ),
    );

    if (!mounted || novaMeta == null) return;
    setState(() => _meta = novaMeta);
    await _storage.salvarMeta(novaMeta);
  }

  void _abrirHistorico() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => HistoricoPage(historico: _historico, meta: _meta),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_carregando) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    final vazio = _registros.isEmpty;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Contador de água'),
        actions: [
          IconButton(
            tooltip: 'Alterar meta',
            icon: const Icon(Icons.flag),
            onPressed: _alterarMeta,
          ),
          IconButton(
            tooltip: 'Histórico',
            icon: const Icon(Icons.history),
            onPressed: _abrirHistorico,
          ),
        ],
      ),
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