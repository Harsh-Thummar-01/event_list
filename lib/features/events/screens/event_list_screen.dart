import 'package:event_list_task/core/constants/api_constants.dart';
import 'package:event_list_task/core/constants/app_string.dart';
import 'package:event_list_task/core/services/api_services.dart';
import 'package:event_list_task/core/services/local_db.dart';
import 'package:event_list_task/core/theme/app_color.dart';
import 'package:event_list_task/core/widgets/circular_progress.dart';
import 'package:event_list_task/core/widgets/text_view.dart';
import 'package:event_list_task/features/auth/provider/auth_provider.dart';
import 'package:event_list_task/features/auth/screens/login_screen.dart';
import 'package:event_list_task/features/events/provider/event_list_provider.dart';
import 'package:event_list_task/features/events/widgets/event_card.dart';
import 'package:firebase_auth/firebase_auth.dart' as auth;

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class EventListScreen extends StatefulWidget {
  const EventListScreen({super.key});

  @override
  State<EventListScreen> createState() => _EventListScreenState();
}

class _EventListScreenState extends State<EventListScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      loadData();
    });
  }

  Future<void> loadData() async {
    await context.read<EventListProvider>().fetchEvents();
    if (context.mounted) {
      context.read<EventListProvider>().favouriteEvents =
          LocalDbHelper().favouriteEvents;
    }
  }

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      color: AppColor.primaryColor,
      onRefresh: () async {
        return loadData();
      },
      child: Scaffold(
        appBar: AppBar(
          title: TextView(
            text: AppString.eventListTitle,
            fontSize: 20,
            fontWeight: FontWeight.bold,
            textColor: AppColor.white,
          ),
          actions: [
            IconButton(
              onPressed: () async {
                final isSuccess = await context
                    .read<AuthProvider>()
                    .logoutUser();
                if (isSuccess) {
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (context) => LoginScreen()),
                    (route) => false,
                  );
                }
              },
              icon: Icon(Icons.logout),
            ),
          ],
        ),
        body: Consumer<EventListProvider>(
          builder: (context, eventListProvider, child) {
            if (eventListProvider.isLoading) {
              return Center(child: circularProgress());
            } else if (eventListProvider.events.isEmpty) {
              return Center(child: Text(AppString.noEvents));
            } else {
              return ListView.builder(
                padding: const EdgeInsets.only(top: 10, right: 10, left: 10),
                itemCount: eventListProvider.events.length,
                itemBuilder: (context, index) {
                  final event = eventListProvider.events[index];
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: EventCard(event: event),
                  );
                },
              );
            }
          },
        ),
      ),
    );
  }
}
