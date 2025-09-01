import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'providers/auth_provider.dart';
import 'providers/event_provider.dart';
import 'screens/login_screen.dart';
import 'services/api_service.dart';

void main() {
  runApp(const MyApp());
}

/// Root widget. Provides single ApiService instance and global providers.
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Provider<ApiService>(
      // Provide ApiService so it can be reused in providers.
      create: (_) => ApiService(),
      child: MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => AuthProvider()),
          ChangeNotifierProvider(
            create: (ctx) => EventProvider(ctx.read<ApiService>()),
          ),
          // PhotoProvider is created per-screen (when viewing an event), so not global here.
        ],
        child: MaterialApp(
          title: 'Event Album',
          debugShowCheckedModeBanner: false,
          theme: ThemeData.light().copyWith(
            colorScheme: ThemeData.light().colorScheme.copyWith(
              primary: Colors.blueAccent,
            ),
          ),
          home: const LoginScreen(), // Login -> Event list
        ),
      ),
    );
  }
}
