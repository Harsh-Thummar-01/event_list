import 'package:event_list_task/core/extension/media_query_extension.dart';
import 'package:event_list_task/core/util/validation.dart';
import 'package:event_list_task/core/theme/app_color.dart';
import 'package:event_list_task/core/constants/app_string.dart';
import 'package:event_list_task/core/widgets/app_button.dart';
import 'package:event_list_task/core/widgets/text_field.dart';
import 'package:event_list_task/core/widgets/text_view.dart';
import 'package:event_list_task/features/auth/provider/auth_provider.dart';
import 'package:event_list_task/features/auth/screens/register_screen.dart';
import 'package:event_list_task/features/auth/widgets/auth_widget.dart';
import 'package:event_list_task/features/events/screens/event_list_screen.dart';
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


  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: !context.watch<AuthProvider>().isLoggedIn,
      child: Scaffold(
        body: SingleChildScrollView(
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: context.height()),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                spacing: 30,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [_buildTitle(), _buildLoginSection()],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTitle() {
    return TextView(
      text: AppString.signInTitle,
      fontSize: 24,
      fontWeight: FontWeight.bold,
      textAlign: TextAlign.center,
    );
  }

  Widget _buildLoginSection() {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          AuthWidget(
            emailController: emailController,
            passwordController: passwordController,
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
