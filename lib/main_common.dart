import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'models/app_env.dart';
import 'providers/store_provider.dart';
import 'screens/home_screen.dart';

void mainCommon(AppEnvironment environment) {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(
    ChangeNotifierProvider(
      create: (context) => StoreProvider(environment: environment),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<StoreProvider>(context);
    final env = provider.environment;

    return MaterialApp(
      title: env.displayName,
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: env.primaryColor,
        fontFamily: 'Inter',
        scaffoldBackgroundColor: const Color(0xFFF8FAFC),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.transparent,
          elevation: 0,
        ),
      ),
      home: const HomeScreen(),
    );
  }
}
