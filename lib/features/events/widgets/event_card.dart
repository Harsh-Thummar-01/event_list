import 'package:event_list_task/core/extension/string_extension.dart';
import 'package:event_list_task/core/theme/app_color.dart';
import 'package:event_list_task/core/widgets/text_view.dart';
import 'package:event_list_task/features/events/model/event_model.dart';
import 'package:event_list_task/features/events/screens/event_details_screen.dart';
import 'package:flutter/material.dart';

class EventCard extends StatelessWidget {
  const EventCard({super.key, required this.event});
  final EventModel event;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => EventDetailsScreen(event: event),
          ),
        );
      },
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: AppColor.white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: AppColor.primaryColor.withValues(alpha: 0.2),
          ),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextView(
                    text: event.title.toCapitalization(),
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                  SizedBox(height: 8),
                  TextView(
                    text: event.description
                        .replaceAll('\n', ' ')
                        .toCapitalization(),
                    fontSize: 13,
                    textColor: AppColor.textColor.withValues(alpha: 0.5),
                    maxLine: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),

            SizedBox(width: 12),
            Icon(
              Icons.arrow_forward_ios,
              size: 16,
              color: AppColor.primaryColor,
            ),
          ],
        ),
      ),
    );
  }
}
