import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:kissable/core/extension/context_extension.dart';
import 'package:kissable/res/components/text.dart';
import 'package:kissable/resources/AppColors.dart';

class PrimaryButton extends StatelessWidget {
  final VoidCallback? onPressed;
  final String label;
  final Widget? labelWidget; // New
  final Color? backgroundColor;
  final EdgeInsets? padding;
  final double? fontSize;
  final Gradient? gradient;
  final double? radius;

  const PrimaryButton({
    super.key,
    required this.onPressed,
    required this.label,
    this.labelWidget,
    this.backgroundColor,
    this.padding,
    this.fontSize,
    this.gradient,
    this.radius,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return _Button(
      labelWidget: labelWidget, // pass the widget
      label: label,
      radius: radius,
      gradient: gradient,
      onPressed: onPressed,
      foregroundColor: colorScheme.onSurface,
      padding: padding,
      fontSize: fontSize,
    );
  }
}


class _Button extends StatelessWidget {
  final VoidCallback? onPressed;
  final Widget? labelWidget;

  final String label;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final double? radius;
  final EdgeInsets? padding;
  final OutlinedBorder? shape;
  final double? fontSize;
  final Gradient? gradient;

  const _Button({
    required this.onPressed,
    this.labelWidget,

    required this.label,
    this.backgroundColor,
    this.foregroundColor,
    this.gradient,
    this.radius,
    this.shape,
    this.padding,
    this.fontSize,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: backgroundColor ?? AppColors.pink, // 👈 set pink as default
        shadowColor: Colors.transparent,
        foregroundColor: Colors.pink,
        padding: padding ??
            const EdgeInsets.symmetric(
              vertical: 13,
              horizontal: 10,
            ),

        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),

      onPressed: onPressed,
      child: Center(
        child:labelWidget ??
            CommonText.semiBold(label,
              size: fontSize ?? 18,
              color: context.colorScheme.surface,
            ),
      ),
    );
  }
}



class ActionButton extends StatelessWidget {
  final String label;
  final Color bgColor;
  final VoidCallback onPressed;

  const ActionButton({
    super.key,
    required this.label,
    required this.bgColor,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return TextButton(
      style: TextButton.styleFrom(
        backgroundColor: bgColor,
        minimumSize: Size(60.w, 30.h),
        padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
      onPressed: onPressed,
      child: Text(
        label,
        style: TextStyle(
          fontSize: 12.sp,
          color: Colors.white,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}

