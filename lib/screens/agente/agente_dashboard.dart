import 'package:flutter/material.dart';

class AgenteDashboard extends StatelessWidget {
  const AgenteDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Dashboard Agente"),
      ),
      body: const Center(
        child: Text(
          "AREA AGENTE",
          style: TextStyle(
            fontSize: 30,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}