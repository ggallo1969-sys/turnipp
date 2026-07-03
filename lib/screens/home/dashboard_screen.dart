import 'package:flutter/material.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Turni Polizia Penitenziaria"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: ListView(
          children: [

            const Text(
              "Buongiorno",
              style: TextStyle(
                fontSize: 18,
              ),
            ),

            const SizedBox(height: 8),

            const Text(
              "Assistente Capo",
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 30),

            Card(
              child: Padding(
                padding: EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    Text(
                      "Turno di oggi",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    SizedBox(height: 20),

                    Row(
                      children: [

                        Icon(
                          Icons.shield,
                          color: Colors.indigo,
                        ),

                        SizedBox(width: 10),

                        Text(
                          "Mattina",
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                      ],
                    ),

                    SizedBox(height: 10),

                    Text(
                      "08:00 - 14:00",
                      style: TextStyle(
                        fontSize: 18,
                      ),
                    )

                  ],
                ),
              ),
            ),

            SizedBox(height: 30),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [

                _info("Ore", "136"),

                _info("Notti", "5"),

                _info("Straordinari", "12"),

              ],
            )

          ],
        ),
      ),
    );
  }

  Widget _info(String titolo, String valore) {
    return Card(
      child: SizedBox(
        width: 100,
        height: 90,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            Text(
              valore,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            Text(titolo)

          ],
        ),
      ),
    );
  }
}