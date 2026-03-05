import 'package:event_list_task/core/extension/media_query_extension.dart';
import 'package:event_list_task/core/theme/app_color.dart';
import 'package:event_list_task/core/widgets/circular_progress.dart';
import 'package:event_list_task/core/widgets/text_view.dart';
import 'package:flutter/material.dart';

class AppButton extends StatefulWidget {
  const AppButton({
    required this.onPressed,
    super.key,
    this.widget,
    this.color,
    this.text,
    this.textColor,
    this.borderRadius,
    this.padding,
    this.isFitBox = false,
    this.isLoading = false,
    this.buttonHeight,
    this.fontSize,
    this.border,
  });

  final Widget? widget;

  // final Size? size;
  final double? borderRadius;
  final double? buttonHeight;
  final void Function() onPressed;
  final Color? color;
  final String? text;
  final bool isFitBox;
  final Color? textColor;
  final EdgeInsets? padding;
  final double? fontSize;
  final bool isLoading;
  final BoxBorder? border;

  @override
  State<AppButton> createState() => _AppButtonState();
}

class _AppButtonState extends State<AppButton>
    with SingleTickerProviderStateMixin {
  late AnimationController animationController;
  late Animation<double> animation;

  @override
  void initState() {
    animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 50),
    );
    animation = Tween<double>(begin: 1, end: 0.9).animate(
      CurvedAnimation(parent: animationController, curve: Curves.easeInOut),
    );
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
    animationController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return IntrinsicWidth(
      child: GestureDetector(
        onTapDown: (_) => animationController.forward(),
        onTapUp: (_) {
          animationController.reverse();
          if (!widget.isLoading) {
            widget.onPressed.call();
          }
        },
        onTapCancel: () => animationController.reverse(),
        child: AnimatedBuilder(
          animation: animationController,
          builder: (context, child) {
            return Transform.scale(scale: animation.value, child: child);
          },
          child: Container(
            padding:
                widget.padding ??
                EdgeInsets.symmetric(
                  horizontal: 15,
                  vertical: widget.isFitBox ? 8 : 0,
                ),
            height: widget.isFitBox
                ? widget.buttonHeight
                : widget.buttonHeight ?? 45,
            width: widget.isFitBox ? null : context.width(),
            decoration: BoxDecoration(
              color: widget.isLoading
                  ? AppColor.primaryColor.withValues(alpha: 0.6)
                  : widget.color ?? AppColor.primaryColor,
              borderRadius: BorderRadius.circular(widget.borderRadius ?? 8),
              border: widget.border,
            ),
            child: Center(
              child: widget.isLoading
                  ? SizedBox(
                      height: 20,
                      width: 20,
                      child: circularProgress(
                        backgroundColor: Colors.black12,
                        strokeWidth: 2,
                        strokeCap: StrokeCap.round,
                        color: AppColor.white,
                      ),
                    )
                  : widget.text != null
                  ? TextView(
                      text: widget.text!,
                      fontWeight: FontWeight.bold,
                      fontSize: widget.fontSize ?? 15,
                      textColor: widget.textColor ?? AppColor.white,
                    )
                  : widget.widget ?? const SizedBox(),
            ),
          ),
        ),
      ),
    );
  }
}
