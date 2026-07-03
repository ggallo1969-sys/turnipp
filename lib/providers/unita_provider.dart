import 'package:flutter/material.dart';

import '../models/unita_operativa.dart';
import '../repositories/unita_repository.dart';

class UnitaProvider extends ChangeNotifier {
  final UnitaRepository _repository = UnitaRepository();

  List<UnitaOperativa> get unita => _repository.getAll();

  void aggiungi(UnitaOperativa nuova) {
    _repository.add(nuova);
    notifyListeners();
  }

  void elimina(UnitaOperativa unita) {
    _repository.remove(unita);
    notifyListeners();
  }
}