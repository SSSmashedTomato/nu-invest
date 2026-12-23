import 'package:flutter/material.dart';

import 'screens/caixinhas_screen.dart';
import 'screens/home_screen.dart';
import 'theme.dart';

void main() {
  runApp(const NuInvestApp());
}

class NuInvestApp extends StatelessWidget {
  const NuInvestApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Nu Invest',
      debugShowCheckedModeBanner: false,
      theme: buildNuTheme(),
      // '/caixinhas' empilha '/' por baixo, então o X volta para a Home.
      initialRoute: CaixinhasScreen.route,
      routes: {
        HomeScreen.route: (_) => const HomeScreen(),
        CaixinhasScreen.route: (_) => const CaixinhasScreen(),
      },
      builder: (context, child) => ColoredBox(
        color: const Color(0xFF111111),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 480),
            child: ClipRect(child: child),
          ),
        ),
      ),
    );
  }
}
