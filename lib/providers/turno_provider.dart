import 'package:flutter/material.dart';

import '../models/turno.dart';
import '../repositories/turno_repository.dart';

class TurnoProvider extends ChangeNotifier {
  final TurnoRepository _repository = TurnoRepository();

  List<Turno> get turni => _repository.getAll();

  void aggiungi(Turno turno) {
    _repository.add(turno);
    notifyListeners();
  }

  void elimina(Turno turno) {
    _repository.remove(turno);
    notifyListeners();
  }
}