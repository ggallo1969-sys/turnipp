import '../models/agente.dart';

class AgenteRepository {
  final List<Agente> _agenti = [
    Agente(
      id: "1",
      matricola: "1001",
      cognome: "Rossi",
      nome: "Mario",
      qualifica: "Assistente Capo",
      ruolo: "Capo Turno",
      unitaOperativa: "Vigilanza Interna",
      telefono: "3331234567",
      email: "m.rossi@turnipp.it",
      dataAssunzione: DateTime(2014, 5, 12),
    ),
    Agente(
      id: "2",
      matricola: "1002",
      cognome: "Bianchi",
      nome: "Luca",
      qualifica: "Sovrintendente",
      ruolo: "Operatore",
      unitaOperativa: "Traduzioni e Piantonamenti",
      telefono: "3337654321",
      email: "l.bianchi@turnipp.it",
      dataAssunzione: DateTime(2018, 2, 1),
    ),
  ];

  List<Agente> getAll() => _agenti;

  void add(Agente agente) => _agenti.add(agente);

  void remove(Agente agente) => _agenti.remove(agente);
}