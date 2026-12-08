import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class AlertMessage extends SnackBar {
  AlertMessage({
    super.key,
    required String title,
    required String? description,
    required super.backgroundColor,
    required Color? foregroundColor,
    Widget? icon,
    super.shape,
    super.duration,
    super.width,
    super.animation,
    super.elevation,
    super.dismissDirection = DismissDirection.horizontal,
    super.onVisible,
    super.clipBehavior = Clip.hardEdge,
  }) : super(
    content: _AlertMessageContent(
      key: UniqueKey(),
      title: title,
      description: description,
      backgroundColor: backgroundColor,
      foregroundColor: foregroundColor,
      icon: icon,
    ),
    margin: const EdgeInsets.fromLTRB(16, 16, 16, 8),
    padding: EdgeInsets.zero,
    behavior: SnackBarBehavior.floating,
  );
}

class _AlertMessageContent extends StatelessWidget {
  final String title;
  final String? description;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final Widget? icon;

  const _AlertMessageContent({
    super.key,
    required this.title,
    required this.description,
    required this.foregroundColor,
    required this.backgroundColor,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final snackBarTheme = theme.snackBarTheme;
    final foregroundColor = this.foregroundColor ?? snackBarTheme.contentTextStyle?.color ?? colorScheme.onBackground;

    Widget alertMessage = Material(
      type: MaterialType.transparency,
      child: Padding(
        padding: const EdgeInsetsDirectional.fromSTEB(8, 8, 16, 8),
        child: IntrinsicHeight(
          child: Row(
            children: [
              Container(
                width: 4,
                decoration: BoxDecoration(
                  color: foregroundColor,
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              const Gap(8),
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Visibility(
                      visible: title.isNotEmpty,
                      child: Text(
                        title,
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: foregroundColor),
                      ),
                    ),
                    if (description != null && description!.isNotEmpty)
                      Text(
                        description!,
                        style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: foregroundColor),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );

    if (icon == null) {
      return alertMessage;
    }

    return Stack(
      clipBehavior: Clip.none,
      children: [
        alertMessage,
        PositionedDirectional(
          end: 8,
          top: -16,
          child: SizedBox.square(dimension: 32, child: icon),
        ),
      ],
    );
  }
}





// class TopAlertOverlay {
//   static OverlayEntry? _currentOverlay;
//
//   static void show({
//     required BuildContext context,
//     required String title,
//     required String? description,
//     required Color backgroundColor,
//     required Color? foregroundColor,
//     Widget? icon,
//     Duration duration = const Duration(seconds: 3),
//   }) {
//     // Remove existing overlay if present
//     _currentOverlay?.remove();
//
//     _currentOverlay = OverlayEntry(
//       builder: (context) => _TopAlertWidget(
//         title: title,
//         description: description,
//         backgroundColor: backgroundColor,
//         foregroundColor: foregroundColor,
//         icon: icon,
//         onDismiss: () {
//           _currentOverlay?.remove();
//           _currentOverlay = null;
//         },
//       ),
//     );
//
//     Overlay.of(context).insert(_currentOverlay!);
//
//     // Auto-dismiss after duration
//     Future.delayed(duration, () {
//       _currentOverlay?.remove();
//       _currentOverlay = null;
//     });
//   }
//
//   static void hide() {
//     _currentOverlay?.remove();
//     _currentOverlay = null;
//   }
// }
//
// class _TopAlertWidget extends StatefulWidget {
//   final String title;
//   final String? description;
//   final Color backgroundColor;
//   final Color? foregroundColor;
//   final Widget? icon;
//   final VoidCallback onDismiss;
//
//   const _TopAlertWidget({
//     required this.title,
//     required this.description,
//     required this.backgroundColor,
//     required this.foregroundColor,
//     required this.onDismiss,
//     this.icon,
//   });
//
//   @override
//   State<_TopAlertWidget> createState() => _TopAlertWidgetState();
// }
//
// class _TopAlertWidgetState extends State<_TopAlertWidget>
//     with SingleTickerProviderStateMixin {
//   late AnimationController _animationController;
//   late Animation<Offset> _slideAnimation;
//
//   @override
//   void initState() {
//     super.initState();
//     _animationController = AnimationController(
//       duration: const Duration(milliseconds: 300),
//       vsync: this,
//     );
//     _slideAnimation = Tween<Offset>(
//       begin: const Offset(0.0, -1.0),
//       end: Offset.zero,
//     ).animate(CurvedAnimation(
//       parent: _animationController,
//       curve: Curves.easeOut,
//     ));
//
//     _animationController.forward();
//   }
//
//   @override
//   void dispose() {
//     _animationController.dispose();
//     super.dispose();
//   }
//
//   void _dismiss() async {
//     await _animationController.reverse();
//     widget.onDismiss();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);
//     final colorScheme = theme.colorScheme;
//     final foregroundColor = widget.foregroundColor ?? colorScheme.onSurface;
//
//     return Positioned(
//       top: MediaQuery.of(context).padding.top,
//       left: 16,
//       right: 16,
//       child: SlideTransition(
//         position: _slideAnimation,
//         child: GestureDetector(
//           onTap: _dismiss,
//           child: Material(
//             elevation: 6,
//             borderRadius: BorderRadius.circular(12),
//             color: widget.backgroundColor,
//             child: Container(
//               constraints: const BoxConstraints(minHeight: 60),
//               child: _buildContent(foregroundColor),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget _buildContent(Color foregroundColor) {
//     Widget alertContent = Padding(
//       padding: const EdgeInsetsDirectional.fromSTEB(8, 8, 16, 8),
//       child: IntrinsicHeight(
//         child: Row(
//           children: [
//             Container(
//               width: 4,
//               decoration: BoxDecoration(
//                 color: foregroundColor,
//                 borderRadius: BorderRadius.circular(8),
//               ),
//             ),
//             const Gap(8),
//             Expanded(
//               child: Column(
//                 mainAxisSize: MainAxisSize.min,
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   if (widget.title.isNotEmpty)
//                     Text(
//                       widget.title,
//                       style: TextStyle(
//                         fontSize: 16,
//                         fontWeight: FontWeight.w700,
//                         color: foregroundColor,
//                       ),
//                     ),
//                   if (widget.description != null && widget.description!.isNotEmpty)
//                     Text(
//                       widget.description!,
//                       style: TextStyle(
//                         fontSize: 12,
//                         fontWeight: FontWeight.w500,
//                         color: foregroundColor,
//                       ),
//                     ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//
//     if (widget.icon == null) {
//       return alertContent;
//     }
//
//     return Stack(
//       clipBehavior: Clip.none,
//       children: [
//         alertContent,
//         PositionedDirectional(
//           end: 8,
//           top: -8,
//           child: SizedBox.square(dimension: 32, child: widget.icon),
//         ),
//       ],
//     );
//   }
// }

