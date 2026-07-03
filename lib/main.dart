import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'providers/auth_provider.dart';
import 'providers/unita_provider.dart';
import 'providers/agente_provider.dart';
import 'providers/turno_provider.dart';
import 'screens/auth/login_screen.dart';
import 'screens/admin/admin_dashboard.dart';
import 'screens/agente/agente_dashboard.dart';
import 'core/theme/app_theme.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
  ChangeNotifierProvider(
    create: (_) => AuthProvider(),
  ),
  ChangeNotifierProvider(
    create: (_) => UnitaProvider(),
  ),
  ChangeNotifierProvider(
    create: (_) => AgenteProvider(),
  ),
  ChangeNotifierProvider(
    create: (_) => TurnoProvider(),
  ),
],
      child: const TurniPP(),
    ),
  );
}

class TurniPP extends StatelessWidget {
  const TurniPP({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
  debugShowCheckedModeBanner: false,
  title: "TurniPP",
  theme: AppTheme.light,
  initialRoute: "/",
  routes: {
    "/": (_) => const LoginScreen(),
    "/admin": (_) => const AdminDashboard(),
    "/agente": (_) => const AgenteDashboard(),
  },
);
    );
  }
}