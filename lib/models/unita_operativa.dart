class UnitaOperativa {
  final String id;
  final String nome;
  final String descrizione;
  final int organicoPrevisto;
  final String responsabile;
  final bool attiva;

  const UnitaOperativa({
    required this.id,
    required this.nome,
    required this.descrizione,
    required this.organicoPrevisto,
    required this.responsabile,
    this.attiva = true,
  });

  factory UnitaOperativa.fromMap(
    String id,
    Map<String, dynamic> map,
  ) {
    return UnitaOperativa(
      id: id,
      nome: map["nome"] ?? "",
      descrizione: map["descrizione"] ?? "",
      organicoPrevisto: map["organicoPrevisto"] ?? 0,
      responsabile: map["responsabile"] ?? "",
      attiva: map["attiva"] ?? true,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      "nome": nome,
      "descrizione": descrizione,
      "organicoPrevisto": organicoPrevisto,
      "responsabile": responsabile,
      "attiva": attiva,
    };
  }
}