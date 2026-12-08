import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:kissable/res/components/text.dart';
import 'package:kissable/resources/AppColors.dart';

class ReusableDropdown extends StatelessWidget {
  final List<String> items;
  final String hintText;
  final double? width;
  final double? height;
  final EdgeInsetsGeometry? padding;
  final Color? borderColor;
  final double borderRadius;
  final TextStyle? textStyle;
  final IconData? icon;
  final Color? iconColor;
  final double? iconSize;
  final String selectedValue;
  final Function(String?) onChanged;

  const ReusableDropdown({
    super.key,
    required this.items,
    this.hintText = 'Select an item',
    required this.selectedValue,
    required this.onChanged,
    this.width,
    this.height = 50,
    this.padding = const EdgeInsets.symmetric(horizontal: 10),
    this.borderColor = Colors.grey,
    this.borderRadius = 8,
    this.textStyle,
    this.icon = Icons.keyboard_arrow_down,
    this.iconColor,
    this.iconSize,
  });

  @override
  Widget build(BuildContext context) {
    final double effectiveWidth = width ?? MediaQuery.of(context).size.width - 200;
    final double effectiveHeight = height ?? 50.0;

    return Container(
      width: effectiveWidth,
      height: effectiveHeight,
      padding: padding,
      decoration: BoxDecoration(
        border: Border.all(color: borderColor ?? Colors.grey),
        borderRadius: BorderRadius.circular(borderRadius),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton2<String>(
          isExpanded: true,
          value: selectedValue.isEmpty ? null : selectedValue,
          hint: CommonText.medium(hintText),
          onChanged: onChanged,
          items: items.map((String item) {
            return DropdownMenuItem<String>(
              value: item,
              child: CommonText.medium(
                item,
                maxLines: 3,
                overflow: TextOverflow.visible,
              ),
            );
          }).toList(),

          buttonStyleData: ButtonStyleData(
            height: effectiveHeight,
            width: effectiveWidth,
            padding: EdgeInsets.zero,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(borderRadius),
            ),
          ),

          dropdownStyleData: DropdownStyleData(
            maxHeight: 250,
            width: effectiveWidth,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
            ),
            offset: const Offset(0, 0),
            elevation: 2,
            scrollbarTheme: ScrollbarThemeData(
              thumbColor: MaterialStateProperty.all(AppColors.grey200), // scrollbar color
              thickness: MaterialStateProperty.all(6), // scrollbar width
              radius: const Radius.circular(8), // rounded scrollbar
            ),
          ),


          menuItemStyleData: const MenuItemStyleData(
            padding: EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            height: 50,
          ),
        ),
      ),
    );
  }
}
