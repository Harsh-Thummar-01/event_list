import 'package:event_list_task/core/services/validation.dart';
import 'package:event_list_task/core/theme/app_color.dart';
import 'package:event_list_task/core/util/app_string.dart';
import 'package:event_list_task/core/widgets/app_button.dart';
import 'package:event_list_task/core/widgets/text_field.dart';
import 'package:event_list_task/core/widgets/text_view.dart';
import 'package:event_list_task/features/auth/provider/auth_provider.dart';
import 'package:event_list_task/features/auth/screens/register_screen.dart';
import 'package:event_list_task/features/home/event_list_screen.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> with Validation {
  final _formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  bool isPasswordVisible = false;

  void togglePasswordVisibility() {
    setState(() {
      isPasswordVisible = !isPasswordVisible;
    });
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: !context.watch<AuthProvider>().isLoggedIn,
      child: Scaffold(
        body: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextView(
                text: AppString.signInTitle,
                fontSize: 30,
                fontWeight: FontWeight.bold,
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 30),

              buildLoginSection(),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildLoginSection() {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          TextView(
            text: AppString.emailLabel,
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
          SizedBox(height: 5),
          CommonTextField(
            hintText: AppString.emailHint,
            controller: emailController,
            validator: (value) => validateEmail(value),
            prefixIcon: const Icon(
              Icons.email_outlined,
              color: AppColor.primaryColor,
            ),
          ),
          const SizedBox(height: 20),
          TextView(
            text: AppString.passwordLabel,
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
          SizedBox(height: 5),
          CommonTextField(
            hintText: AppString.passwordHint,
            controller: passwordController,
            validator: (value) => validatePassword(value),
            obscureText: !isPasswordVisible,
            prefixIcon: const Icon(
              Icons.lock_outline,
              color: AppColor.primaryColor,
            ),
            suffixIcon: GestureDetector(
              onTap: togglePasswordVisibility,
              child: isPasswordVisible
                  ? Icon(
                      Icons.visibility,
                      color: AppColor.primaryColor.withValues(alpha: 0.4),
                    )
                  : Icon(
                      Icons.visibility_off,
                      color: AppColor.primaryColor.withValues(alpha: 0.4),
                    ),
            ),
          ),
          const SizedBox(height: 20),

          Consumer<AuthProvider>(
            builder: (context, authProvider, child) {
              return AppButton(
                onPressed: () async {
                  if (!_formKey.currentState!.validate()) {
                    return;
                  }
                  final isSuccess = await authProvider.loginUser(
                    email: emailController.text.trim(),
                    password: passwordController.text.trim(),
                  );

                  if (isSuccess) {
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const EventListScreen(),
                      ),
                      (route) => false,
                    );
                  }
                },
                isLoading: authProvider.isLoggedIn,
                text: AppString.signIn,
              );
            },
          ),
          SizedBox(height: 10),

          Align(
            child: RichText(
              text: TextSpan(
                text: AppString.dontHaveAccount,
                style: const TextStyle(color: AppColor.textColor),
                children: [
                  TextSpan(
                    text: ' ${AppString.signUp}',
                    recognizer: TapGestureRecognizer()
                      ..onTap = () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const RegisterScreen(),
                          ),
                        );
                      },
                    style: const TextStyle(
                      color: AppColor.primaryColor,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
