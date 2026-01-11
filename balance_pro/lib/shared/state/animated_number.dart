import 'dart:math' as math;
import 'package:flutter/material.dart';

class AnimatedNumber extends StatelessWidget {
  final double value;
  final Duration duration;
  final Curve curve;

  /// عرض النص (مثلاً: $ , %)
  final String prefix;
  final String suffix;

  /// عدد الخانات العشرية
  final int fractionDigits;

  /// تنسيق بسيط للفواصل 12,480.90
  final bool useThousandsSeparator;

  final TextStyle? style;

  const AnimatedNumber({
    super.key,
    required this.value,
    this.duration = const Duration(milliseconds: 900),
    this.curve = Curves.easeOutCubic,
    this.prefix = '',
    this.suffix = '',
    this.fractionDigits = 2,
    this.useThousandsSeparator = true,
    this.style,
  });

  String _format(double n) {
    final fixed = n.toStringAsFixed(fractionDigits);

    if (!useThousandsSeparator) return fixed;

    final parts = fixed.split('.');
    final intPart = parts[0];
    final decPart = parts.length > 1 ? '.${parts[1]}' : '';

    final chars = intPart.split('');
    final buf = StringBuffer();

    for (int i = 0; i < chars.length; i++) {
      final left = chars.length - i;
      buf.write(chars[i]);
      if (left > 1 && left % 3 == 1) buf.write(',');
    }

    return '${buf.toString()}$decPart';
  }

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: 0, end: value),
      duration: duration,
      curve: curve,
      builder: (_, v, __) {
        final safe = v.isFinite ? v : 0.0;
        return Text(
          '$prefix${_format(math.max(0, safe))}$suffix',
          style: style,
        );
      },
    );
  }
}
