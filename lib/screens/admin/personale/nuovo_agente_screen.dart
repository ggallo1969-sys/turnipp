import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../models/agente.dart';
import '../../../providers/agente_provider.dart';
import '../../../providers/unita_provider.dart';

class NuovoAgenteScreen extends StatefulWidget {
  const NuovoAgenteScreen({super.key});

  @override
  State<NuovoAgenteScreen> createState() => _NuovoAgenteScreenState();
}

class _NuovoAgenteScreenState extends State<NuovoAgenteScreen> {
  final _formKey = GlobalKey<FormState>();

  final matricola = TextEditingController();
  final nome = TextEditingController();
  final cognome = TextEditingController();
  final ruolo = TextEditingController();
  final telefono = TextEditingController();
  final email = TextEditingController();

  String? qualifica;
  String? unitaOperativa;
  DateTime dataAssunzione = DateTime.now();

  final List<String> qualifiche = [
    "Agente",
    "Agente Scelto",
    "Assistente",
    "Assistente Capo",
    "Sovrintendente",
    "Sovrintendente Capo",
    "Ispettore",
    "Ispettore Capo",
    "Commissario",
  ];

  Future<void> scegliData() async {
    final data = await showDatePicker(
      context: context,
      initialDate: dataAssunzione,
      firstDate: DateTime(1980),
      lastDate: DateTime.now(),
    );

    if (data != null) {
      setState(() {
        dataAssunzione = data;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final unita = context.watch<UnitaProvider>().unita;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Nuovo Agente"),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [

            TextFormField(
              controller: matricola,
              decoration: const InputDecoration(
                labelText: "Matricola",
              ),
              validator: (v) =>
                  v == null || v.isEmpty ? "Inserire la matricola" : null,
            ),

            const SizedBox(height: 15),

            TextFormField(
              controller: cognome,
              decoration: const InputDecoration(
                labelText: "Cognome",
              ),
              validator: (v) =>
                  v == null || v.isEmpty ? "Inserire il cognome" : null,
            ),

            const SizedBox(height: 15),

            TextFormField(
              controller: nome,
              decoration: const InputDecoration(
                labelText: "Nome",
              ),
              validator: (v) =>
                  v == null || v.isEmpty ? "Inserire il nome" : null,
            ),

            const SizedBox(height: 15),

            DropdownButtonFormField<String>(
              value: qualifica,
              decoration: const InputDecoration(
                labelText: "Qualifica",
              ),
              items: qualifiche
                  .map(
                    (e) => DropdownMenuItem(
                      value: e,
                      child: Text(e),
                    ),
                  )
                  .toList(),
              onChanged: (v) {
                setState(() {
                  qualifica = v;
                });
              },
            ),

            const SizedBox(height: 15),

            TextFormField(
              controller: ruolo,
              decoration: const InputDecoration(
                labelText: "Ruolo",
              ),
            ),

            const SizedBox(height: 15),

            DropdownButtonFormField<String>(
              value: unitaOperativa,
              decoration: const InputDecoration(
                labelText: "Unità Operativa",
              ),
              items: unita
                  .map(
                    (u) => DropdownMenuItem(
                      value: u.nome,
                      child: Text(u.nome),
                    ),
                  )
                  .toList(),
              onChanged: (v) {
                setState(() {
                  unitaOperativa = v;
                });
              },
            ),

            const SizedBox(height: 15),

            TextFormField(
              controller: telefono,
              decoration: const InputDecoration(
                labelText: "Telefono",
              ),
            ),

            const SizedBox(height: 15),

            TextFormField(
              controller: email,
              decoration: const InputDecoration(
                labelText: "Email",
              ),
            ),

            const SizedBox(height: 20),

            Card(
              child: ListTile(
                leading: const Icon(Icons.calendar_month),
                title: const Text("Data assunzione"),
                subtitle: Text(
                  "${dataAssunzione.day}/${dataAssunzione.month}/${dataAssunzione.year}",
                ),
                trailing: const Icon(Icons.edit_calendar),
                onTap: scegliData,
              ),
            ),

            const SizedBox(height: 30),

            FilledButton.icon(
              icon: const Icon(Icons.save),
              label: const Text("SALVA AGENTE"),
              onPressed: () {

                if (!_formKey.currentState!.validate()) {
                  return;
                }

                context.read<AgenteProvider>().aggiungi(

                  Agente(
                    id: DateTime.now()
                        .millisecondsSinceEpoch
                        .toString(),

                    matricola: matricola.text,

                    cognome: cognome.text,

                    nome: nome.text,

                    qualifica: qualifica ?? "",

                    ruolo: ruolo.text,

                    unitaOperativa: unitaOperativa ?? "",

                    telefono: telefono.text,

                    email: email.text,

                    dataAssunzione: dataAssunzione,

                    ferieResidue: 32,

                    oreStraordinario: 0,

                    attivo: true,
                  ),
                );

                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }
}