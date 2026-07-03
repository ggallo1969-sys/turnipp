import '../models/turno.dart';

class TurnoRepository {
  final List<Turno> _turni = [];

  List<Turno> getAll() => _turni;

  void add(Turno turno) {
    _turni.add(turno);
  }

  void remove(Turno turno) {
    _turni.remove(turno);
  }
}