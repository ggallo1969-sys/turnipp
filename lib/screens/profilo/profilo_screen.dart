import 'package:flutter/material.dart';

class ProfiloScreen extends StatelessWidget {
  const ProfiloScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Text(
          "Profilo",
          style: TextStyle(fontSize: 30),
        ),
      ),
    );
  }
}