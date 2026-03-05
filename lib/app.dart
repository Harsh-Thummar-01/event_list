import 'package:event_list_task/core/theme/app_color.dart';
import 'package:event_list_task/features/auth/provider/auth_provider.dart';
import 'package:event_list_task/features/auth/screens/login_screen.dart';
import 'package:event_list_task/features/events/screens/event_list_screen.dart';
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
        theme: ThemeData(
          scaffoldBackgroundColor: AppColor.white,

          appBarTheme: AppBarTheme(
            backgroundColor: AppColor.primaryColor,
            actionsIconTheme: IconThemeData(color: AppColor.white),
            centerTitle: true,
          ),
        ),
        builder: (context, child) {
          return MediaQuery(
            data: MediaQuery.of(
              context,
            ).copyWith(textScaler: TextScaler.noScaling),
            child: child!,
          );
        },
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
