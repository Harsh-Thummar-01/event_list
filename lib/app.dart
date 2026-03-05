import 'package:event_list_task/features/auth/provider/auth_provider.dart';
import 'package:event_list_task/features/auth/screens/login_screen.dart';
import 'package:event_list_task/features/home/event_list_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => SystemChannels.textInput.invokeMethod('TextInput.hide'),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: Consumer<AuthProvider>(
          builder: (context, authProvider, child) {
            return authProvider.isUserLoggedIn
                ? const EventListScreen()
                : const LoginScreen();
          },
        ),
      ),
    );
  }
}
