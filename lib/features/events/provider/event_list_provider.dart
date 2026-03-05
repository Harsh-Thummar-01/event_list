import 'package:event_list_task/core/constants/api_constants.dart';
import 'package:event_list_task/core/services/api_services.dart';
import 'package:event_list_task/core/services/local_db.dart';
import 'package:event_list_task/features/events/model/event_model.dart';
import 'package:flutter/material.dart';

class EventListProvider extends ChangeNotifier {
  bool isLoading = false;
  List<EventModel> events = [];
  List<int> favouriteEvents = LocalDbHelper().favouriteEvents;

  void changeLoadingStatus(bool status) {
    isLoading = status;
    notifyListeners();
  }

  Future<void> fetchEvents() async {
    changeLoadingStatus(true);
    final response = await ApiService().getApi(ApiConstants.posts);
    if (response != null) {
      final List<dynamic> data = response as List<dynamic>;
      events = data.map((event) => EventModel.fromJson(event)).toList();
      notifyListeners();
    } else {
      events = [];
      notifyListeners();
    }
    changeLoadingStatus(false);
  }

  void addAndRemoveFromFavourites(int eventId) {
    if (!favouriteEvents.contains(eventId)) {
      favouriteEvents.add(eventId);
    } else {
      favouriteEvents.remove(eventId);
    }
    LocalDbHelper().favouriteEvents = favouriteEvents;
    notifyListeners();
  }

  bool isEventFavourite(int eventId) {
    return favouriteEvents.contains(eventId);
  }
}
