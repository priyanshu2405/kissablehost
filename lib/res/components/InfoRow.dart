import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:kissable/res/components/text.dart';

class InfoRowRequest extends StatelessWidget {
  final String label;
  final String value;
  final bool show; // for conditional rendering

  const InfoRowRequest({
    super.key,
    required this.label,
    required this.value,
    this.show = true,
  });

  @override
  Widget build(BuildContext context) {
    if (!show) return const SizedBox.shrink(); // don’t render if not needed
    return Padding(
      padding: EdgeInsets.all(8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Label + colon in one box
          Flexible(
            flex: 3,
            child: Row(
              mainAxisSize: MainAxisSize.max, // shrink to fit text
              children: [
                Expanded(
                  child: Text(
                    label,
                    style: const TextStyle(fontWeight: FontWeight.w500),
                    // softWrap: true,       // ✅ allow wrapping
                    maxLines: 2,       // ✅ no max lines

                    // overflow: TextOverflow.ellipsis,
                  ),
                ),
                const Text(":"), // stick immediately after label
              ],
            ),
          ),
          SizedBox(width: 5.w),
          // Value
          Flexible(
            flex: 3,
            child: CommonText(
              value,
              size: 12.sp,
              // style: const TextStyle(fontWeight: FontWeight.normal, ),
              // // overflow: TextOverflow.ellipsis,
              // softWrap: true,       // ✅ allow wrapping
              maxLines: 2,       // ✅ no max lines

            ),
          ),
        ],
      ),
    );
  }
}

class InfoRowDetails extends StatelessWidget {
  final String label;
  final String value;
  final bool isRequired;
  final CrossAxisAlignment crossAxisAlignment;

  const InfoRowDetails({
    Key? key,
    required this.label,
    required this.value,
    this.isRequired = true,
    this.crossAxisAlignment = CrossAxisAlignment.start,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (!isRequired && (value.isEmpty || value == "N/A")) {
      return const SizedBox.shrink();
    }

    return Column(
      children: [
        Row(
          crossAxisAlignment: crossAxisAlignment,
          children: [
            Expanded(
              // flex: 5,
              child: Text(label, style: TextStyle(fontWeight: FontWeight.w500)),
            ),
            Text(":", style: TextStyle(fontWeight: FontWeight.w500)),
            SizedBox(width: 20.w),
            Expanded(
              child: Text(
                value,
                style: TextStyle(fontWeight: FontWeight.normal),
              ),
            ),
          ],
        ),
        SizedBox(height: 8.h),
      ],
    );
  }
}

class InfoRowEquipment extends StatelessWidget {
  final String label;
  final String value;
  final bool show; // for conditional rendering

  const InfoRowEquipment({
    super.key,
    required this.label,
    required this.value,
    this.show = true,
  });

  @override
  Widget build(BuildContext context) {
    if (!show) return const SizedBox.shrink(); // don’t render if not needed
    return Padding(
      padding: EdgeInsets.only(bottom: 8.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            // width: 120.w,
            child: Text(
              label,
              style: const TextStyle(fontWeight: FontWeight.w500),
            ),
          ),
          const Text(":", style: TextStyle(fontWeight: FontWeight.w500)),
          SizedBox(width: 20.w),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(fontWeight: FontWeight.normal),
            ),
          ),
        ],
      ),
    );
  }
}
