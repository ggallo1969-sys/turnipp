class Agente {
  final String id;
  final String matricola;
  final String cognome;
  final String nome;
  final String qualifica;
  final String ruolo;
  final String unitaOperativa;
  final String telefono;
  final String email;
  final DateTime dataAssunzione;
  final int ferieResidue;
  final int oreStraordinario;
  final bool attivo;

  const Agente({
    required this.id,
    required this.matricola,
    required this.cognome,
    required this.nome,
    required this.qualifica,
    required this.ruolo,
    required this.unitaOperativa,
    required this.telefono,
    required this.email,
    required this.dataAssunzione,
    this.ferieResidue = 32,
    this.oreStraordinario = 0,
    this.attivo = true,
  });

  factory Agente.fromMap(String id, Map<String, dynamic> map) {
    return Agente(
      id: id,
      matricola: map["matricola"] ?? "",
      cognome: map["cognome"] ?? "",
      nome: map["nome"] ?? "",
      qualifica: map["qualifica"] ?? "",
      ruolo: map["ruolo"] ?? "",
      unitaOperativa: map["unitaOperativa"] ?? "",
      telefono: map["telefono"] ?? "",
      email: map["email"] ?? "",
      dataAssunzione: DateTime.parse(map["dataAssunzione"]),
      ferieResidue: map["ferieResidue"] ?? 32,
      oreStraordinario: map["oreStraordinario"] ?? 0,
      attivo: map["attivo"] ?? true,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      "matricola": matricola,
      "cognome": cognome,
      "nome": nome,
      "qualifica": qualifica,
      "ruolo": ruolo,
      "unitaOperativa": unitaOperativa,
      "telefono": telefono,
      "email": email,
      "dataAssunzione": dataAssunzione.toIso8601String(),
      "ferieResidue": ferieResidue,
      "oreStraordinario": oreStraordinario,
      "attivo": attivo,
    };
  }
}