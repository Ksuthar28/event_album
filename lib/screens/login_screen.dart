import 'package:event_album/widgets/cached_image.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/auth_provider.dart';
import 'event_list_screen.dart';

/// Login screen shows a "Continue with Google" button.
/// On press it shows an inline loader (merged screen 1 + 2 behavior),
/// simulates login, then navigates to EventListScreen.
class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();

    return Scaffold(
      body: Center(
        child: auth.loading
            ? const CircularProgressIndicator()
            : ElevatedButton.icon(
                icon: CachedImage(
                  'https://img.icons8.com/?size=100&id=17949&format=png&color=000000',
                  width: 18,
                  height: 18,
                ),
                label: const Text('Continue with Google'),
                onPressed: () async {
                  await context.read<AuthProvider>().signIn();
                  // After simulated login, navigate to events screen
                  if (context.mounted) {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const EventListScreen(),
                      ),
                    );
                  }
                },
              ),
      ),
    );
  }
}
