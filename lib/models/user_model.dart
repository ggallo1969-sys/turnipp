enum UserRole {
  agente,
  admin,
}

class UserModel {
  final String id;
  final String matricola;
  final String nome;
  final String cognome;
  final String reparto;
  final String qualifica;
  final UserRole ruolo;

  const UserModel({
    required this.id,
    required this.matricola,
    required this.nome,
    required this.cognome,
    required this.reparto,
    required this.qualifica,
    required this.ruolo,
  });

  String get nomeCompleto => "$cognome $nome";
}