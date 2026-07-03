import 'package:flutter/material.dart';

class UnitaOperativaScreen extends StatelessWidget {
  const UnitaOperativaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final unita = [
      "Vigilanza Interna",
      "Traduzioni e Piantonamenti",
      "Portineria",
      "Matricola",
      "Colloqui",
      "Sala Regia",
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Unità Operative"),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: const Icon(Icons.add),
      ),
      body: ListView.builder(
        itemCount: unita.length,
        itemBuilder: (context, index) {
          return Card(
            child: ListTile(
              leading: const Icon(Icons.apartment),
              title: Text(unita[index]),
              subtitle: const Text("Organico: --"),
              trailing: const Icon(Icons.chevron_right),
            ),
          );
        },
      ),
    );
  }
}