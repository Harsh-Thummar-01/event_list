import 'package:event_list_task/core/services/local_db.dart';
import 'package:event_list_task/features/auth/screens/login_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class EventListScreen extends StatefulWidget {
  const EventListScreen({super.key});

  @override
  State<EventListScreen> createState() => _EventListScreenState();
}

class _EventListScreenState extends State<EventListScreen> {
  @override
  Widget build(BuildContext context) {
    print(LocalDbHelper().user?.uid);
    return Scaffold(
      appBar: AppBar(
        title: GestureDetector(
          onTap: () {
            FirebaseAuth.instance.signOut();
            LocalDbHelper().clearUserData();
            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(builder: (context) => LoginScreen()),
              (route) => false,
            );
          },
          child: Icon(Icons.event),
        ),
      ),
      body: Center(child: Text("Welcome to the Event List Screen!")),
    );
  }
}
