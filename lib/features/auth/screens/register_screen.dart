import 'package:event_list_task/core/services/validation.dart';
import 'package:event_list_task/core/theme/app_color.dart';
import 'package:event_list_task/core/util/app_string.dart';
import 'package:event_list_task/core/widgets/app_button.dart';
import 'package:event_list_task/core/widgets/text_field.dart';
import 'package:event_list_task/core/widgets/text_view.dart';
import 'package:event_list_task/features/auth/provider/auth_provider.dart';
import 'package:event_list_task/features/home/event_list_screen.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> with Validation {
  final _formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  bool isPasswordVisible = false;
  bool isConfirmPasswordVisible = false;

  void togglePasswordVisibility() {
    setState(() {
      isPasswordVisible = !isPasswordVisible;
    });
  }

  void toggleConfirmPasswordVisibility() {
    setState(() {
      isConfirmPasswordVisible = !isConfirmPasswordVisible;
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
                text: AppString.signUpTitle,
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

          TextView(
            text: AppString.confirmPasswordLabel,
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
          SizedBox(height: 5),
          CommonTextField(
            hintText: AppString.confirmPasswordHint,
            controller: confirmPasswordController,
            validator: (value) =>
                validateConfirmPassword(value, passwordController.text),
            obscureText: !isConfirmPasswordVisible,
            prefixIcon: const Icon(
              Icons.lock_outline,
              color: AppColor.primaryColor,
            ),
            suffixIcon: GestureDetector(
              onTap: toggleConfirmPasswordVisibility,
              child: isConfirmPasswordVisible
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
                  final isSuccess = await authProvider.registerUser(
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
                text: AppString.signUp,
                isLoading: authProvider.isLoggedIn,
              );
            },
          ),
          SizedBox(height: 10),

          Align(
            child: RichText(
              text: TextSpan(
                text: AppString.alreadyHaveAccount,
                style: const TextStyle(color: AppColor.textColor),
                children: [
                  TextSpan(
                    text: ' ${AppString.signIn}',
                    recognizer: TapGestureRecognizer()
                      ..onTap = () {
                        Navigator.pop(context);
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
