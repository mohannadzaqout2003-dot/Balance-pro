import 'package:flutter/material.dart';
import '../../theme/theme_x.dart'; // ✅ context.c

class NotificationCard extends StatelessWidget {
  final IconData icon;
  final Color iconBgColor; // tone color (dynamic from screen)
  final String title;
  final String subtitle;
  final String time;
  final String? tag;
  final bool isRead;
  final VoidCallback? onTap;

  const NotificationCard({
    super.key,
    required this.icon,
    required this.iconBgColor,
    required this.title,
    required this.subtitle,
    required this.time,
    this.tag,
    this.isRead = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final c = context.c;

    final titleColor = isRead ? c.textSecondary : c.textPrimary;

    // خلفية الكارد: تختلف لو مقروء/غير مقروء + تتأقلم مع الثيم
    final cardBg = isRead
        ? c.surface.withOpacity(0.70)
        : c.surface.withOpacity(0.92);

    // Tag chip (محايد) + يستفيد من primary (بدل أخضر neon ثابت)
    final tagBg = c.primary.withOpacity(0.12);
    final tagFg = c.primary;

    // Unread dot
    final unreadDot = c.secondary;

    return InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: cardBg,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: c.border),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Icon circle
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: iconBgColor.withOpacity(0.16),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: iconBgColor, size: 22),
            ),
            const SizedBox(width: 12),

            // Texts
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: titleColor,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: c.textSecondary,
                      fontSize: 12,
                      height: 1.3,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    time,
                    style: TextStyle(
                      color: c.textSecondary.withOpacity(0.75),
                      fontSize: 11,
                    ),
                  ),
                ],
              ),
            ),

            // Tag + unread dot
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                if (tag != null)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: tagBg,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: c.border),
                    ),
                    child: Text(
                      tag!,
                      style: TextStyle(
                        color: tagFg,
                        fontSize: 11,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                const SizedBox(height: 8),
                if (!isRead)
                  Container(
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: unreadDot,
                      shape: BoxShape.circle,
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
