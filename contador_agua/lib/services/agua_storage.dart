import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

String chaveDoDia(DateTime data) {
  final mes = data.month.toString().padLeft(2, '0');
  final dia = data.day.toString().padLeft(2, '0');
  return '${data.year}-$mes-$dia';
}

class AguaStorage {
  Future<Map<String, List<int>>> carregarHistorico() async {
    final prefs = await SharedPreferences.getInstance();
    final texto = prefs.getString('historico');
    if (texto == null) return {};

    final dados = jsonDecode(texto) as Map<String, dynamic>;
    return dados.map(
      (dia, lista) => MapEntry(dia, List<int>.from(lista as List)),
    );
  }

  Future<void> salvarHistorico(Map<String, List<int>> historico) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('historico', jsonEncode(historico));
  }

  Future<int> carregarMeta() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt('meta') ?? 2000;
  }

  Future<void> salvarMeta(int meta) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('meta', meta);
  }
}