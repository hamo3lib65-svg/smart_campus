import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'firebase_options.dart';
import 'models/class_entry.dart';
import 'screens/auth_screen.dart';
import 'screens/main_screen.dart';
import 'services/settings_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await Hive.initFlutter();
  Hive.registerAdapter(ClassEntryAdapter());
  await Hive.openBox<ClassEntry>('schedule');
  final prefs = await SharedPreferences.getInstance();
  final dark = prefs.getBool('darkMode') ?? false;
  runApp(SmartCampusApp(initialDarkMode: dark));
}

class SmartCampusApp extends StatefulWidget {
  const SmartCampusApp({super.key, required this.initialDarkMode});
  final bool initialDarkMode;
  @override
  State<SmartCampusApp> createState() => _SmartCampusAppState();
}

class _SmartCampusAppState extends State<SmartCampusApp> {
  late bool darkMode = widget.initialDarkMode;

  Future<void> changeTheme(bool value) async {
    setState(() => darkMode = value);
    await SettingsService.saveDarkMode(value);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Smart Campus',
      debugShowCheckedModeBanner: false,
      themeMode: darkMode ? ThemeMode.dark : ThemeMode.light,
      theme: ThemeData(colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo), useMaterial3: true),
      darkTheme: ThemeData(colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo, brightness: Brightness.dark), useMaterial3: true),
      home: StreamBuilder(
        stream: AuthScreen.authState,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Scaffold(body: Center(child: CircularProgressIndicator()));
          }
          if (snapshot.data == null) return const AuthScreen();
          return MainScreen(darkMode: darkMode, onThemeChanged: changeTheme);
        },
      ),
    );
  }
}
