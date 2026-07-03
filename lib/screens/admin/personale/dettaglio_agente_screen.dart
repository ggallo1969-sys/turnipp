import 'package:flutter/material.dart';

import '../../../models/agente.dart';

class DettaglioAgenteScreen extends StatelessWidget {
  final Agente agente;

  const DettaglioAgenteScreen({
    super.key,
    required this.agente,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("${agente.cognome} ${agente.nome}"),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const CircleAvatar(
            radius: 50,
            child: Icon(Icons.person, size: 60),
          ),
          const SizedBox(height: 25),

          ListTile(
            leading: const Icon(Icons.badge),
            title: const Text("Matricola"),
            subtitle: Text(agente.matricola),
          ),

          ListTile(
            leading: const Icon(Icons.workspace_premium),
            title: const Text("Qualifica"),
            subtitle: Text(agente.qualifica),
          ),

          ListTile(
            leading: const Icon(Icons.shield),
            title: const Text("Ruolo"),
            subtitle: Text(agente.ruolo),
          ),

          ListTile(
            leading: const Icon(Icons.apartment),
            title: const Text("Unità Operativa"),
            subtitle: Text(agente.unitaOperativa),
          ),

          ListTile(
            leading: const Icon(Icons.phone),
            title: const Text("Telefono"),
            subtitle: Text(agente.telefono),
          ),

          ListTile(
            leading: const Icon(Icons.email),
            title: const Text("Email"),
            subtitle: Text(agente.email),
          ),

          ListTile(
            leading: const Icon(Icons.beach_access),
            title: const Text("Ferie residue"),
            subtitle: Text("${agente.ferieResidue} giorni"),
          ),

          ListTile(
            leading: const Icon(Icons.schedule),
            title: const Text("Straordinario"),
            subtitle: Text("${agente.oreStraordinario} ore"),
          ),

          const SizedBox(height: 30),

          FilledButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.edit),
            label: const Text("Modifica"),
          ),

          const SizedBox(height: 10),

          FilledButton.icon(
            style: FilledButton.styleFrom(
              backgroundColor: Colors.red,
            ),
            onPressed: () {},
            icon: const Icon(Icons.delete),
            label: const Text("Elimina"),
          ),
        ],
      ),
    );
  }
}