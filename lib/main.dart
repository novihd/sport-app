import 'package:flutter/material.dart';
import 'package:sport_app/di/service_locator.dart';
import 'package:sport_app/theme.dart';
import 'package:sport_app/ui/leaderboard/leaderboard_page.dart';

void main() {
  setupServiceLocator();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: SportsAppTheme.lightTheme,
      home: const LeaderboardPage(),
    );
  }
}