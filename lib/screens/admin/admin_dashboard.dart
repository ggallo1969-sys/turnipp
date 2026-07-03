import 'package:flutter/material.dart';

import 'personale/personale_screen.dart';
import 'unita_operativa/unita_operativa_screen.dart';
import 'turni/turni_screen.dart';
class AdminDashboard extends StatelessWidget {
  const AdminDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Dashboard Amministratore"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: ListView(
          children: [
            const Text(
              "Benvenuto Amministratore",
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            const Text(
              "Gestione completa del personale",
              style: TextStyle(fontSize: 16),
            ),

            const SizedBox(height: 30),

            Row(
              children: [
                Expanded(
                  child: _infoCard(
                    "Agenti",
                    "126",
                    Icons.people,
                    Colors.blue,
                  ),
                ),
                const SizedBox(width: 20),
                Expanded(
                  child: _infoCard(
                    "Turni Oggi",
                    "82",
                    Icons.calendar_month,
                    Colors.green,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            Row(
              children: [
                Expanded(
                  child: _infoCard(
                    "Ferie",
                    "18",
                    Icons.beach_access,
                    Colors.orange,
                  ),
                ),
                const SizedBox(width: 20),
                Expanded(
                  child: _infoCard(
                    "Richieste",
                    "5",
                    Icons.notifications,
                    Colors.red,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 40),

            const Text(
              "Moduli",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            Wrap(
              spacing: 20,
              runSpacing: 20,
              children: [

                _menuCard(
  context,
  "Personale",
  Icons.people,
  Colors.blue,
  const PersonaleScreen(),
),

                _menuCard(
  context,
  "Turni",
  Icons.calendar_month,
  Colors.green,
  const TurniScreen(),
),

                _menuCard(
                  context,
                  "Calendario",
                  Icons.event,
                  Colors.indigo,
                  null,
                ),

                _menuCard(
                  context,
                  "Ferie",
                  Icons.beach_access,
                  Colors.orange,
                  null,
                ),

                _menuCard(
                  context,
                  "Cambi Turno",
                  Icons.swap_horiz,
                  Colors.teal,
                  null,
                ),

                _menuCard(
                  context,
                  "Statistiche",
                  Icons.bar_chart,
                  Colors.purple,
                  null,
                ),

                _menuCard(
  context,
  "Unità Operative",
  Icons.apartment,
  Colors.brown,
  const UnitaOperativaScreen(),
),

                _menuCard(
                  context,
                  "Impostazioni",
                  Icons.settings,
                  Colors.grey,
                  null,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  static Widget _infoCard(
    String titolo,
    String valore,
    IconData icona,
    Color colore,
  ) {
    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Icon(
              icona,
              color: colore,
              size: 40,
            ),
            const SizedBox(height: 10),
            Text(
              valore,
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 5),
            Text(titolo),
          ],
        ),
      ),
    );
  }

  static Widget _menuCard(
    BuildContext context,
    String titolo,
    IconData icona,
    Color colore,
    Widget? pagina,
  ) {
    return SizedBox(
      width: 180,
      height: 150,
      child: Card(
        elevation: 5,
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: () {
  if (pagina != null) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => pagina,
      ),
    );
  }
},
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icona,
                size: 50,
                color: colore,
              ),
              const SizedBox(height: 15),
              Text(
                titolo,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}