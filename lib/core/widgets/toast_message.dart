import 'package:event_list_task/core/theme/app_color.dart';
import 'package:fluttertoast/fluttertoast.dart';

mixin ToastMessage {
  void showToast(String message) {
    Fluttertoast.showToast(
      msg: message,
      toastLength: Toast.LENGTH_SHORT, // Duration: LENGTH_SHORT or LENGTH_LONG
      gravity: ToastGravity.BOTTOM, // Duration for iOS/Web
      backgroundColor: AppColor.black, // Background color
      textColor: AppColor.white, // Text color
      fontSize: 16, // Font size
    );
  }
}
