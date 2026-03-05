import 'package:event_list_task/core/constants/app_string.dart';
import 'package:event_list_task/core/theme/app_color.dart';
import 'package:event_list_task/core/util/validation.dart';
import 'package:event_list_task/core/widgets/text_field.dart';
import 'package:event_list_task/core/widgets/text_view.dart';
import 'package:flutter/material.dart';

class AuthWidget extends StatefulWidget {
  const AuthWidget({
    super.key,
    required this.emailController,
    required this.passwordController,
    this.confirmPasswordController,
  });
  final TextEditingController emailController;
  final TextEditingController passwordController;
  final TextEditingController? confirmPasswordController;

  @override
  State<AuthWidget> createState() => _AuthWidgetState();
}

class _AuthWidgetState extends State<AuthWidget> with Validation {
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
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        TextView(
          text: AppString.emailLabel,
          fontSize: 15,
          fontWeight: FontWeight.w500,
        ),
        SizedBox(height: 5),
        CommonTextField(
          hintText: AppString.emailHint,
          controller: widget.emailController,
          textInputType: TextInputType.emailAddress,
          validator: (value) => validateEmail(value),
          prefixIcon: const Icon(
            Icons.email_outlined,
            color: AppColor.primaryColor,
          ),
        ),
        const SizedBox(height: 12),
        TextView(
          text: AppString.passwordLabel,
          fontSize: 15,
          fontWeight: FontWeight.w500,
        ),
        SizedBox(height: 5),
        CommonTextField(
          hintText: AppString.passwordHint,
          controller: widget.passwordController,
          validator: (value) => validatePassword(value),
          obscureText: !isPasswordVisible,
          textInputAction: widget.confirmPasswordController != null
              ? TextInputAction.next
              : TextInputAction.done,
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
        if (widget.confirmPasswordController != null) ...{
          const SizedBox(height: 12),
          TextView(
            text: AppString.confirmPasswordLabel,
            fontSize: 15,
            fontWeight: FontWeight.w500,
          ),
          SizedBox(height: 5),
          CommonTextField(
            hintText: AppString.confirmPasswordHint,
            controller: widget.confirmPasswordController!,
            textInputAction: TextInputAction.done,
            validator: (value) =>
                validateConfirmPassword(value, widget.passwordController.text),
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
        },
      ],
    );
  }
}
