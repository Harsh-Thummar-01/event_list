import 'package:event_list_task/core/constants/app_string.dart';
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
          showToast(AppString.loginFailed);
          changeLoginStatus(false);
          return false;
        }
        final userModel = UserModel(uid: user.uid, email: user.email ?? '');
        LocalDbHelper().user = userModel;
        showToast(AppString.loginSuccessful);
        changeLoginStatus(false);
        return true;
      } else {
        showToast(AppString.loginFailed);
        changeLoginStatus(false);
        return false;
      }
    } on FirebaseAuthException catch (e) {
      loginErrorHandler(e);
      changeLoginStatus(false);
      return false;
    } catch (e) {
      showToast(AppString.loginFailed);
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
          showToast(AppString.registrationFailed);
          changeLoginStatus(false);
          return false;
        }
        final userModel = UserModel(uid: user.uid, email: user.email ?? '');
        LocalDbHelper().user = userModel;
        showToast(AppString.registrationSuccessful);
        changeLoginStatus(false);
        return true;
      } else {
        showToast(AppString.registrationFailed);
        changeLoginStatus(false);
        return false;
      }
    } on FirebaseAuthException catch (e) {
      registrationErrorHandler(e);
      changeLoginStatus(false);
      return false;
    } catch (e) {
      showToast(AppString.registrationFailed);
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
      showToast(AppString.logoutSuccessful);
      return true;
    } catch (e) {
      showToast(AppString.logoutFailed);
      return false;
    }
  }

  void loginErrorHandler(FirebaseAuthException e) {
    switch (e.code) {
      case 'user-not-found':
        showToast(AppString.notUser);
        break;

      case 'wrong-password':
        showToast(AppString.wrongPassword);
        break;

      case 'invalid-email':
        showToast(AppString.invalidEmail);
        break;

      case 'user-disabled':
        showToast(AppString.userDisabled);
        break;

      case 'too-many-requests':
        showToast(AppString.tooManyRequests);
        break;

      default:
        showToast(e.message ?? AppString.loginFailed);
    }
  }

  void registrationErrorHandler(FirebaseAuthException e) {
    switch (e.code) {
      case 'email-already-in-use':
        showToast(AppString.emailAlreadyInUse);
        break;

      case 'invalid-email':
        showToast(AppString.invalidEmail);
        break;

      case 'operation-not-allowed':
        showToast(AppString.operationNotAllowed);
        break;

      case 'weak-password':
        showToast(AppString.weakPassword);
        break;

      default:
        showToast(e.message ?? AppString.registrationFailed);
    }
  }
}
