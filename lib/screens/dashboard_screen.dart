import 'package:flutter/material.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Turni Polizia Penitenziaria"),
      ),

      drawer: Drawer(
        child: ListView(
          children: const [

            DrawerHeader(
              decoration: BoxDecoration(
                color: Colors.indigo,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Icon(
                    Icons.shield,
                    color: Colors.white,
                    size: 50,
                  ),
                  SizedBox(height: 10),
                  Text(
                    "TurniPP",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    "Polizia Penitenziaria",
                    style: TextStyle(color: Colors.white70),
                  )
                ],
              ),
            ),

            ListTile(
              leading: Icon(Icons.home),
              title: Text("Dashboard"),
            ),

            ListTile(
              leading: Icon(Icons.calendar_month),
              title: Text("Calendario"),
            ),

            ListTile(
              leading: Icon(Icons.swap_horiz),
              title: Text("Cambi Turno"),
            ),

            ListTile(
              leading: Icon(Icons.beach_access),
              title: Text("Ferie"),
            ),

            ListTile(
              leading: Icon(Icons.assignment),
              title: Text("Permessi"),
            ),

            Divider(),

            ListTile(
              leading: Icon(Icons.bar_chart),
              title: Text("Statistiche"),
            ),

            ListTile(
              leading: Icon(Icons.picture_as_pdf),
              title: Text("Esporta PDF"),
            ),

            ListTile(
              leading: Icon(Icons.table_chart),
              title: Text("Esporta Excel"),
            ),

            Divider(),

            ListTile(
              leading: Icon(Icons.settings),
              title: Text("Impostazioni"),
            ),

            ListTile(
              leading: Icon(Icons.logout),
              title: Text("Logout"),
            ),
          ],
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: ListView(
          children: [

            const Text(
              "Buongiorno",
              style: TextStyle(fontSize: 22),
            ),

            const SizedBox(height: 5),

            const Text(
              "Assistente Capo",
              style: TextStyle(
                fontSize: 34,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 30),

            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [

                    Text(
                      "Turno di oggi",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                      ),
                    ),

                    SizedBox(height: 20),

                    Row(
                      children: [

                        Icon(
                          Icons.shield,
                          size: 40,
                          color: Colors.indigo,
                        ),

                        SizedBox(width: 15),

                        Column(
                          crossAxisAlignment:
                              CrossAxisAlignment.start,

                          children: [

                            Text(
                              "Mattina",
                              style: TextStyle(
                                fontSize: 30,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            Text(
                              "08:00 - 14:00",
                              style: TextStyle(fontSize: 20),
                            ),
                          ],
                        )
                      ],
                    )
                  ],
                ),
              ),
            ),

            const SizedBox(height: 25),

            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 3,
              crossAxisSpacing: 15,
              mainAxisSpacing: 15,

              children: const [

                _MenuCard(Icons.calendar_month, "Calendario"),
                _MenuCard(Icons.swap_horiz, "Cambi"),
                _MenuCard(Icons.beach_access, "Ferie"),
                _MenuCard(Icons.assignment, "Permessi"),
                _MenuCard(Icons.bar_chart, "Statistiche"),
                _MenuCard(Icons.person, "Profilo"),

              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _MenuCard extends StatelessWidget {
  final IconData icon;
  final String title;

  const _MenuCard(this.icon, this.title);

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,

      child: InkWell(
        borderRadius: BorderRadius.circular(15),

        onTap: () {},

        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,

          children: [

            Icon(
              icon,
              size: 42,
              color: Colors.indigo,
            ),

            const SizedBox(height: 10),

            Text(
              title,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}