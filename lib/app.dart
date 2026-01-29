import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/settings_provider.dart';
import 'providers/progress_provider.dart';
import 'providers/favorites_provider.dart';
import 'providers/quiz_provider.dart';
import 'providers/audio_provider.dart';
import 'screens/home_screen.dart';

/// Main app widget
class LingoTapProApp extends StatelessWidget {
  const LingoTapProApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => SettingsProvider()..initialize()),
        ChangeNotifierProvider(create: (_) => ProgressProvider()..initialize()),
        ChangeNotifierProvider(create: (_) => FavoritesProvider()..initialize()),
        ChangeNotifierProvider(create: (_) => QuizProvider()),
        ChangeNotifierProvider(create: (_) => AudioProvider()),
      ],
      child: Consumer<SettingsProvider>(
        builder: (context, settings, child) {
          return MaterialApp(
            title: 'LingoTap Pro',
            debugShowCheckedModeBanner: false,
            theme: ThemeData(
              useMaterial3: true,
              colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
            ),
            darkTheme: ThemeData(
              useMaterial3: true,
              colorScheme: ColorScheme.fromSeed(
                seedColor: Colors.blue,
                brightness: Brightness.dark,
              ),
            ),
            themeMode: settings.getMaterialThemeMode(),
            home: const HomeScreen(),
          );
        },
      ),
    );
  }
}

