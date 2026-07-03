import 'package:flutter/material.dart';

import '../models/agente.dart';
import '../repositories/agente_repository.dart';

class AgenteProvider extends ChangeNotifier {
  final AgenteRepository _repository = AgenteRepository();

  List<Agente> get agenti => _repository.getAll();

  void aggiungi(Agente agente) {
    _repository.add(agente);
    notifyListeners();
  }

  void elimina(Agente agente) {
    _repository.remove(agente);
    notifyListeners();
  }
}