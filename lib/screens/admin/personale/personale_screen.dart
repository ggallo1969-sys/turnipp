import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../models/agente.dart';
import '../../../providers/agente_provider.dart';
import 'dettaglio_agente_screen.dart';
import 'nuovo_agente_screen.dart';

class PersonaleScreen extends StatelessWidget {
  const PersonaleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final agenti = context.watch<AgenteProvider>().agenti;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Gestione Personale"),
        centerTitle: true,
      ),

      floatingActionButton: FloatingActionButton.extended(
        icon: const Icon(Icons.person_add),
        label: const Text("Nuovo"),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const NuovoAgenteScreen(),
            ),
          );
        },
      ),

      body: agenti.isEmpty
          ? const Center(
              child: Text(
                "Nessun agente presente",
                style: TextStyle(
                  fontSize: 18,
                ),
              ),
            )
          : ListView.separated(
              padding: const EdgeInsets.all(12),
              itemCount: agenti.length,
              separatorBuilder: (_, __) => const SizedBox(height: 8),
              itemBuilder: (context, index) {
                final Agente agente = agenti[index];

                return Card(
                  elevation: 3,
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor:
                          Theme.of(context).colorScheme.primaryContainer,
                      child: const Icon(Icons.person),
                    ),

                    title: Text(
                      "${agente.cognome} ${agente.nome}",
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(agente.qualifica),
                        Text(
                          agente.unitaOperativa,
                          style: TextStyle(
                            color: Colors.grey.shade600,
                          ),
                        ),
                      ],
                    ),

                    trailing: const Icon(Icons.chevron_right),

                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => DettaglioAgenteScreen(
                            agente: agente,
                          ),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
    );
  }
}