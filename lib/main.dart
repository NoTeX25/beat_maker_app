import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'theme/hacker_theme.dart';
import 'screens/home_screen.dart';
import 'providers/project_provider.dart';
import 'providers/audio_provider.dart';

void main() {
  runApp(const BeatMakerApp());
}

class BeatMakerApp extends StatelessWidget {
  const BeatMakerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ProjectProvider()),
        ChangeNotifierProvider(create: (_) => AudioProvider()),
      ],
      child: MaterialApp(
        title: 'BEATΣ - Hacker Edition',
        theme: HackerTheme.darkTheme,
        debugShowCheckedModeBanner: false,
        home: const HomeScreen(),
      ),
    );
  }
}
