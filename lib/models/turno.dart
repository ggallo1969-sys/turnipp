class Turno {
  final String id;
  final String agenteId;
  final DateTime data;
  final String codice;
  final String orario;
  final String servizio;
  final String note;

  const Turno({
    required this.id,
    required this.agenteId,
    required this.data,
    required this.codice,
    required this.orario,
    required this.servizio,
    this.note = "",
  });

  factory Turno.fromMap(String id, Map<String, dynamic> map) {
    return Turno(
      id: id,
      agenteId: map["agenteId"] ?? "",
      data: DateTime.parse(map["data"]),
      codice: map["codice"] ?? "",
      orario: map["orario"] ?? "",
      servizio: map["servizio"] ?? "",
      note: map["note"] ?? "",
    );
  }

  Map<String, dynamic> toMap() {
    return {
      "agenteId": agenteId,
      "data": data.toIso8601String(),
      "codice": codice,
      "orario": orario,
      "servizio": servizio,
      "note": note,
    };
  }
}