import 'package:flutter/material.dart';

class PersonaleScreen extends StatelessWidget {
  const PersonaleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final agenti = [
      "Mario Rossi",
      "Luigi Bianchi",
      "Marco Verdi",
      "Antonio Esposito",
      "Francesco Romano",
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Gestione Personale"),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: const Icon(Icons.person_add),
      ),
      body: ListView.builder(
        itemCount: agenti.length,
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.symmetric(
              horizontal: 15,
              vertical: 6,
            ),
            child: ListTile(
              leading: const CircleAvatar(
                child: Icon(Icons.person),
              ),
              title: Text(agenti[index]),
              subtitle: const Text("Assistente Capo"),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {},
            ),
          );
        },
      ),
    );
  }
}