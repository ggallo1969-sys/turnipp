import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/auth_provider.dart';
import '../../models/user_model.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final matricolaController = TextEditingController();
  final passwordController = TextEditingController();

  bool loading = false;

  @override
  Widget build(BuildContext context) {
    final auth = Provider.of<AuthProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Login TurniPP"),
      ),
      body: Center(
        child: SizedBox(
          width: 350,
          child: Card(
            elevation: 5,
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.shield, size: 70),
                  const SizedBox(height: 20),

                  TextField(
                    controller: matricolaController,
                    decoration: const InputDecoration(
                      labelText: "Matricola",
                    ),
                  ),

                  const SizedBox(height: 15),

                  TextField(
                    controller: passwordController,
                    obscureText: true,
                    decoration: const InputDecoration(
                      labelText: "Password",
                    ),
                  ),

                  const SizedBox(height: 25),

                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: loading
                          ? null
                          : () async {
                              setState(() {
                                loading = true;
                              });

                              bool ok = await auth.login(
                                matricolaController.text,
                                passwordController.text,
                              );

                              setState(() {
                                loading = false;
                              });

                              if (!context.mounted) return;

                              if (!ok) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text("Credenziali non valide"),
                                  ),
                                );
                                return;
                              }

                              if (auth.user!.ruolo == UserRole.admin) {
                                Navigator.pushReplacementNamed(
                                    context, "/admin");
                              } else {
                                Navigator.pushReplacementNamed(
                                    context, "/agente");
                              }
                            },
                      child: loading
                          ? const CircularProgressIndicator()
                          : const Text("ACCEDI"),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}