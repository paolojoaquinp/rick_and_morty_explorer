import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'src/features/shared/app_shell/app_shell.dart';
import 'src/core/design/tokens/tokens.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light, // White icons
      statusBarBrightness: Brightness.dark, // For iOS
    ),
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Rick and Morty Explorer',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Palette.primary,
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: Palette.background,
        fontFamily: AppTextStyle.fontFamilyBody,
      ),
      home: const AppShell(),
    );
  }
}


