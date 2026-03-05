import 'package:event_list_task/core/services/local_db.dart';
import 'package:event_list_task/core/widgets/toast_message.dart';
import 'package:event_list_task/features/auth/model/user_model.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/widgets.dart';

class AuthProvider extends ChangeNotifier with ToastMessage {
  bool isLoggedIn = false;
  void changeLoginStatus(bool status) {
    isLoggedIn = status;
    notifyListeners();
  }

  Future<bool> loginUser({
    required String email,
    required String password,
  }) async {
    changeLoginStatus(true);
    try {
      final userCredential = await FirebaseAuth.instance
          .signInWithEmailAndPassword(email: email, password: password);
      if (userCredential.user != null) {
        final user = userCredential.user;
        if (user == null) {
          showToast("Login Failed");
          changeLoginStatus(false);
          return false;
        }
        final userModel = UserModel(uid: user.uid, email: user.email ?? '');
        LocalDbHelper().user = userModel;
        showToast("Login Successful");
        changeLoginStatus(false);
        return true;
      } else {
        showToast("Login Failed");
        changeLoginStatus(false);
        return false;
      }
    } on FirebaseAuthException catch (e) {
      String message;

      switch (e.code) {
        case 'user-not-found':
          message = "No user found with this email.";
          break;

        case 'wrong-password':
          message = "Incorrect password.";
          break;

        case 'invalid-email':
          message = "Invalid email address.";
          break;

        case 'user-disabled':
          message = "This account has been disabled.";
          break;

        case 'too-many-requests':
          message = "Too many attempts. Try again later.";
          break;

        default:
          message = e.message ?? "Login Failed";
      }
      showToast(message);
      changeLoginStatus(false);
      return false;
    } catch (e) {
      showToast("Something went wrong");
      return false;
    } finally {
      changeLoginStatus(false);
      notifyListeners();
    }
  }

  Future<bool> registerUser({
    required String email,
    required String password,
  }) async {
    changeLoginStatus(true);
    try {
      final userCredential = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(email: email, password: password);
      if (userCredential.user != null) {
        final user = userCredential.user;
        if (user == null) {
          showToast("Registration Failed");
          changeLoginStatus(false);
          return false;
        }
        final userModel = UserModel(uid: user.uid, email: user.email ?? '');
        LocalDbHelper().user = userModel;
        showToast("Registration Successful");
        changeLoginStatus(false);
        return true;
      } else {
        showToast("Registration Failed");
        changeLoginStatus(false);
        return false;
      }
    } on FirebaseAuthException catch (e) {
      String message;

      switch (e.code) {
        case 'email-already-in-use':
          message = "This email is already in use.";
          break;

        case 'invalid-email':
          message = "Invalid email address.";
          break;

        case 'operation-not-allowed':
          message = "Email/password accounts are not enabled.";
          break;

        case 'weak-password':
          message = "The password is too weak.";
          break;

        default:
          message = e.message ?? "Registration Failed";
      }
      showToast(message);
      changeLoginStatus(false);
      return false;
    } catch (e) {
      showToast("Something went wrong");
      changeLoginStatus(false);
      return false;
    } finally {
      changeLoginStatus(false);
      notifyListeners();
    }
  }

  bool get isUserLoggedIn => LocalDbHelper().user != null;

  Future<bool> logoutUser() async {
    try {
      await FirebaseAuth.instance.signOut();
      LocalDbHelper().clearUserData();
      showToast("Logged out successfully");
      return true;
    } catch (e) {
      showToast("Something went wrong");
      return false;
    }
  }
}
