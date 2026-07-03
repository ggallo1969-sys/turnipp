import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../providers/agente_provider.dart';

class TurniScreen extends StatefulWidget {
  const TurniScreen({super.key});

  @override
  State<TurniScreen> createState() => _TurniScreenState();
}

class _TurniScreenState extends State<TurniScreen> {
  final List<String> codici = const [
    "",
    "M",
    "P",
    "N",
    "R",
    "F",
    "MAL",
    "PER",
    "MIS",
    "CORSO",
  ];

  final Map<String, String> turni = {};

  @override
  Widget build(BuildContext context) {
    final agenti = context.watch<AgenteProvider>().agenti;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Gestione Turni"),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: agenti.length,
        itemBuilder: (context, index) {
          final agente = agenti[index];

          return Card(
            margin: const EdgeInsets.only(bottom: 10),
            child: ListTile(
              leading: const CircleAvatar(
                child: Icon(Icons.person),
              ),
              title: Text(
                "${agente.cognome} ${agente.nome}",
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
              subtitle: Text(agente.unitaOperativa),
              trailing: SizedBox(
                width: 120,
                child: DropdownButtonFormField<String>(
                  value: turni[agente.id],
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                    isDense: true,
                  ),
                  hint: const Text("Turno"),
                  items: codici
                      .map(
                        (codice) => DropdownMenuItem(
                          value: codice,
                          child: Text(
                            codice.isEmpty ? "-" : codice,
                          ),
                        ),
                      )
                      .toList(),
                  onChanged: (value) {
                    setState(() {
                      turni[agente.id] = value ?? "";
                    });
                  },
                ),
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        icon: const Icon(Icons.save),
        label: const Text("SALVA"),
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text("Turni salvati"),
            ),
          );
        },
      ),
    );
  }
}