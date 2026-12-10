import 'package:flutter/material.dart';

void main() => runApp(const Wvs2App());

class Wvs2App extends StatelessWidget {
  const Wvs2App({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        title: 'WVS2 Fusion',
        theme: ThemeData(colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF397A45)), useMaterial3: true),
        home: const MainMenuPage(),
      );
}

class MainMenuPage extends StatelessWidget {
  const MainMenuPage({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        body: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
              Text('WVS2 Fusion', style: Theme.of(context).textTheme.headlineLarge),
              const SizedBox(height: 32),
              FilledButton(onPressed: () {}, child: const Text('Play')),
              const SizedBox(height: 12),
              OutlinedButton(onPressed: () {}, child: const Text('Multiplayer')),
              const SizedBox(height: 12),
              TextButton(onPressed: () {}, child: const Text('Settings')),
            ]),
          ),
        ),
      );
}
