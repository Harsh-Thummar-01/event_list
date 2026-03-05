import 'package:event_list_task/features/auth/provider/auth_provider.dart';
import 'package:event_list_task/features/events/provider/event_list_provider.dart';
import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';

class ProviderHelper {
  static List<SingleChildWidget> providers = [
    ChangeNotifierProvider<AuthProvider>(create: (_) => AuthProvider()),
    ChangeNotifierProvider<EventListProvider>(
      create: (_) => EventListProvider(),
    ),
  ];
}
