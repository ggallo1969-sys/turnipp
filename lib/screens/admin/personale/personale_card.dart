import 'package:flutter/material.dart';
import '../../../models/agente.dart';

class PersonaleCard extends StatelessWidget {
  final Agente agente;

  const PersonaleCard({
    super.key,
    required this.agente,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      child: ListTile(
        leading: const CircleAvatar(
          child: Icon(Icons.person),
        ),
        title: Text(
          "${agente.cognome} ${agente.nome}",
        ),
        subtitle: Text(
          "${agente.ruolo}\n${agente.reparto}",
        ),
        isThreeLine: true,
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              icon: const Icon(Icons.edit),
              onPressed: () {},
            ),
            IconButton(
              icon: const Icon(Icons.delete),
              onPressed: () {},
            ),
          ],
        ),
      ),
    );
  }
}