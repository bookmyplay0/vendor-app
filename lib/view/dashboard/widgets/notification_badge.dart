import 'package:flutter/material.dart';

class NotificationBadge extends StatelessWidget {
  final int count;
  final VoidCallback onPressed;
  final double size;
  final double iconSize;
  final Color iconColor;
  final Color badgeColor;
  final Color textColor;
  final double badgeSize;

  const NotificationBadge({
    Key? key,
    required this.count,
    required this.onPressed,
    this.size = 40,
    this.iconSize = 28,
    this.iconColor = const Color(0xFFFF6B00),
    this.badgeColor = Colors.red,
    this.textColor = Colors.white,
    this.badgeSize = 18,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: SizedBox(
        width: size,
        height: size,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Center(
              child: Icon(
                Icons.notifications,
                color: iconColor,
                size: iconSize,
              ),
            ),
            if (count > 0)
              Positioned(
                right: 0,
                top: 0,
                child: Container(
                  padding: const EdgeInsets.all(3),
                  decoration: BoxDecoration(
                    color: badgeColor,
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 1.5),
                  ),
                  constraints: BoxConstraints(
                    minWidth: badgeSize,
                    minHeight: badgeSize,
                  ),
                  child: Center(
                    child: Text(
                      count > 9 ? "9+" : count.toString(),
                      style: TextStyle(
                        color: textColor,
                        fontSize: badgeSize * 0.6,
                        fontWeight: FontWeight.bold,
                        height: 1,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
