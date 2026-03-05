import 'package:event_list_task/app.dart';
import 'package:event_list_task/core/services/helper/provider_helper.dart';
import 'package:event_list_task/core/services/local_db.dart';
import 'package:event_list_task/features/auth/provider/auth_provider.dart';
import 'package:event_list_task/features/events/provider/event_list_provider.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  await LocalDbHelper().init();
  runApp(
    MultiProvider(providers: ProviderHelper.providers, child: const MyApp()),
  );
}
