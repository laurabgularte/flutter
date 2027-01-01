import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/tarefa.dart';

class TarefaStorage {
  Future<List<Tarefa>> carregar() async {
    final prefs = await SharedPreferences.getInstance();
    final texto = prefs.getString('tarefas');
    if (texto == null) return [];

    final lista = jsonDecode(texto) as List;
    return lista
        .map((item) => Tarefa.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  Future<void> salvar(List<Tarefa> tarefas) async {
    final prefs = await SharedPreferences.getInstance();
    final texto = jsonEncode(tarefas.map((t) => t.toJson()).toList());
    await prefs.setString('tarefas', texto);
  }
}