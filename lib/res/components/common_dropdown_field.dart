import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class CommonDropdownField<T> extends StatelessWidget {
  final T? value;
  final List<DropdownMenuItem<T>> items;
  final ValueChanged<T?>? onChanged;
  final FormFieldValidator<T>? validator;

  final String? hintText;
  final String? labelText;
  final bool? isRequired;
  final bool enable;
  final bool roundBorder;

  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final BoxConstraints? prefixConstraints;
  final BoxConstraints? suffixConstraints;

  final EdgeInsets? contentPadding;
  final InputBorder? enabledBoder;
  final InputBorder? focusBoder;
  final InputBorder? errorBorder;
  final InputBorder? disabledBorder;
  final InputBorder? focusedErrorBorder;
  final InputBorder? border;

  final TextStyle? hintStyle;
  final TextStyle? labelStyle;
  final Color? filledColor;
  final bool? isDense;

  const CommonDropdownField({
    super.key,
    required this.items,
    this.value,
    this.onChanged,
    this.validator,
    this.hintText,
    this.labelText,
    this.isRequired = false,
    this.enable = true,
    this.roundBorder = false,
    this.prefixIcon,
    this.suffixIcon,
    this.prefixConstraints,
    this.suffixConstraints,
    this.contentPadding,
    this.enabledBoder,
    this.focusBoder,
    this.errorBorder,
    this.disabledBorder,
    this.focusedErrorBorder,
    this.border,
    this.hintStyle,
    this.labelStyle,
    this.filledColor,
    this.isDense,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        /// DROPDOWN FIELD
        DropdownButtonFormField<T>(
          value: value,
          validator: validator,
          onChanged: enable ? onChanged : null,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          isExpanded: true,
          icon: const Icon(Icons.keyboard_arrow_down_rounded),

          decoration: InputDecoration(
            hintText: hintText,
            hintStyle: hintStyle ??
                TextStyle(
                  fontWeight: FontWeight.w400,
                  color: Theme.of(context).colorScheme.onTertiaryFixedVariant,
                ),

            contentPadding:
            contentPadding ?? const EdgeInsets.symmetric(vertical: 15, horizontal: 12),

            prefixIcon: prefixIcon,
            suffixIcon: suffixIcon,
            prefixIconConstraints:
            prefixConstraints ?? const BoxConstraints(maxWidth: 200, maxHeight: 200),
            suffixIconConstraints:
            suffixConstraints ?? const BoxConstraints(maxWidth: 100, maxHeight: 100),

            /// SAME BORDER SYSTEM AS CommonTextField
            enabledBorder: enabledBoder ??
                OutlineInputBorder(
                  borderRadius: BorderRadius.circular(roundBorder ? 30 : 8),
                  borderSide: const BorderSide(color: Color(0xFFBBBBBB), width: 1),
                ),

            focusedBorder: focusBoder ??
                OutlineInputBorder(
                  borderRadius: BorderRadius.circular(roundBorder ? 30 : 8),
                  borderSide: BorderSide(
                    color: Theme.of(context).colorScheme.primary,
                    width: 1.5,
                  ),
                ),

            errorBorder: errorBorder ??
                OutlineInputBorder(
                  borderRadius: BorderRadius.circular(roundBorder ? 30 : 8),
                  borderSide: BorderSide(color: Theme.of(context).colorScheme.error),
                ),

            focusedErrorBorder: focusedErrorBorder ??
                OutlineInputBorder(
                  borderRadius: BorderRadius.circular(roundBorder ? 30 : 8),
                  borderSide: BorderSide(
                    color: Theme.of(context).colorScheme.error,
                    width: 1.5,
                  ),
                ),

            disabledBorder: disabledBorder ??
                OutlineInputBorder(
                  borderRadius: BorderRadius.circular(roundBorder ? 30 : 8),
                  borderSide: const BorderSide(color: Colors.grey),
                ),

            border: border ??
                OutlineInputBorder(
                  borderRadius: BorderRadius.circular(roundBorder ? 30 : 8),
                  borderSide: const BorderSide(color: Color(0xFFBBBBBB)),
                ),

            filled: true,
            fillColor: filledColor ?? Theme.of(context).colorScheme.surface,
            isDense: isDense ?? false,
            isCollapsed: true,
          ),

          items: items,
        ),
      ],
    );
  }
}