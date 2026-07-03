import '../models/unita_operativa.dart';

class UnitaRepository {
  final List<UnitaOperativa> _unita = [
    const UnitaOperativa(
      id: "1",
      nome: "Vigilanza Interna",
      descrizione: "Servizio di vigilanza",
      organicoPrevisto: 40,
      responsabile: "Isp. Rossi",
    ),
    const UnitaOperativa(
      id: "2",
      nome: "Traduzioni e Piantonamenti",
      descrizione: "Traduzioni",
      organicoPrevisto: 18,
      responsabile: "Sov. Bianchi",
    ),
    const UnitaOperativa(
      id: "3",
      nome: "Matricola",
      descrizione: "Ufficio Matricola",
      organicoPrevisto: 8,
      responsabile: "Isp. Verdi",
    ),
  ];

  List<UnitaOperativa> getAll() => _unita;

  void add(UnitaOperativa unita) {
    _unita.add(unita);
  }

  void remove(UnitaOperativa unita) {
    _unita.remove(unita);
  }
}