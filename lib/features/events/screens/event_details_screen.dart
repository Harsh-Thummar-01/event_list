import 'package:event_list_task/core/extension/string_extension.dart';
import 'package:event_list_task/core/theme/app_color.dart';
import 'package:event_list_task/core/widgets/text_view.dart';
import 'package:event_list_task/features/events/model/event_model.dart';
import 'package:event_list_task/features/events/provider/event_list_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class EventDetailsScreen extends StatelessWidget {
  const EventDetailsScreen({super.key, required this.event});
  final EventModel event;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        leading: GestureDetector(
          onTap: () {
            Navigator.pop(context);
          },
          child: Icon(Icons.arrow_back_ios, size: 22, color: AppColor.white),
        ),
        title: TextView(
          text: event.id.toString(),
          fontSize: 20,
          fontWeight: FontWeight.bold,
          textColor: AppColor.white,
        ),
        centerTitle: false,
        titleSpacing: 0,
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Consumer<EventListProvider>(
              builder: (context, eventListProvider, child) {
                final isFavourite = eventListProvider.isEventFavourite(
                  event.id,
                );
                return GestureDetector(
                  onTap: () {
                    eventListProvider.addAndRemoveFromFavourites(event.id);
                  },
                  child: Icon(
                    isFavourite ? Icons.favorite : Icons.favorite_border,
                    size: 22,
                    color: AppColor.white,
                  ),
                );
              },
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 20),
          child: Column(
            children: [
              TextView(
                text: event.title.toCapitalization(),
                fontSize: 18,
                fontWeight: FontWeight.bold,
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 12),
              TextView(
                text: event.description
                    .replaceAll('\n', ' ')
                    .toCapitalization(),
                textColor: AppColor.textColor.withValues(alpha: 0.6),
                textAlign: TextAlign.justify,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
