import 'package:flutter/material.dart';

enum AppIconButtonType { filled, outlined, transparent }

class CustomIconButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback? onTap;
  final double size;
  final double iconSize;
  final Color? iconColor;
  final Color? backgroundColor;
  final Color? borderColor;
  final bool isLoading;
  final int? badgeCount;
  final AppIconButtonType type;

  const CustomIconButton({
    super.key,
    required this.icon,
    this.onTap,
    this.size = 44,
    this.iconSize = 22,
    this.iconColor,
    this.backgroundColor,
    this.borderColor,
    this.isLoading = false,
    this.badgeCount,
    this.type = AppIconButtonType.filled,
  });

  @override
  Widget build(BuildContext context) {
    Color bgColor;
    BoxBorder? border;

    switch (type) {
      case AppIconButtonType.filled:
        bgColor = backgroundColor ?? Colors.blue;
        break;
      case AppIconButtonType.outlined:
        bgColor = Colors.transparent;
        border = Border.all(color: borderColor ?? Colors.blue);
        break;
      case AppIconButtonType.transparent:
        bgColor = Colors.transparent;
        break;
    }

    return Stack(
      clipBehavior: Clip.none,
      children: [
        Material(
          color: bgColor,
          shape: const CircleBorder(),
          child: InkWell(
            onTap: isLoading ? null : onTap,
            customBorder: const CircleBorder(),
            child: Container(
              height: size,
              width: size,
              decoration: BoxDecoration(shape: BoxShape.circle, border: border),
              child: Center(
                child: isLoading
                    ? SizedBox(
                        height: iconSize,
                        width: iconSize,
                        child: const CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                    : Icon(
                        icon,
                        size: iconSize,
                        color:
                            iconColor ??
                            (type == AppIconButtonType.filled
                                ? Colors.white
                                : Colors.blue),
                      ),
              ),
            ),
          ),
        ),

        /// Badge
        if (badgeCount != null && badgeCount! > 0)
          Positioned(
            right: -4,
            top: -4,
            child: Container(
              padding: const EdgeInsets.all(4),
              decoration: const BoxDecoration(
                color: Colors.red,
                shape: BoxShape.circle,
              ),
              constraints: const BoxConstraints(minWidth: 18, minHeight: 18),
              child: Center(
                child: Text(
                  badgeCount! > 9 ? "9+" : badgeCount.toString(),
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}
