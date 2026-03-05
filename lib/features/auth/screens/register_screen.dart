import 'package:event_list_task/core/extension/media_query_extension.dart';
import 'package:event_list_task/core/util/validation.dart';
import 'package:event_list_task/core/theme/app_color.dart';
import 'package:event_list_task/core/constants/app_string.dart';
import 'package:event_list_task/core/widgets/app_button.dart';
import 'package:event_list_task/core/widgets/text_view.dart';
import 'package:event_list_task/features/auth/provider/auth_provider.dart';
import 'package:event_list_task/features/auth/widgets/auth_widget.dart';
import 'package:event_list_task/features/events/screens/event_list_screen.dart';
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

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: !context.watch<AuthProvider>().isLoggedIn,
      child: Scaffold(
        body: SingleChildScrollView(
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: context.height()),
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  spacing: 30,
                  children: [_buildTitle(), buildLoginSection()],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTitle() {
    return TextView(
      text: AppString.signUpTitle,
      fontSize: 24,
      fontWeight: FontWeight.bold,
      textAlign: TextAlign.center,
    );
  }

  Widget buildLoginSection() {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          AuthWidget(
            emailController: emailController,
            passwordController: passwordController,
            confirmPasswordController: confirmPasswordController,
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
