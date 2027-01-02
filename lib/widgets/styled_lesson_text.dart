import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

enum LessonSpanKind { plain, bold, code }

class LessonTextSegment {
  final String text;
  final LessonSpanKind kind;

  const LessonTextSegment(this.text, this.kind);
}

/// Zero-dependency inline markdown renderer for lesson text.
/// Safely converts `**bold**` and `` `inline code` `` spans into styled
/// [TextSpan]s while preserving unmatched markers verbatim.
class StyledLessonText extends StatelessWidget {
  final String text;
  final TextStyle? style;
  final Color? boldColor;
  final Color? codeColor;
  final Color? codeBackground;
  final int? maxLines;
  final TextOverflow? overflow;
  final TextAlign? textAlign;
  final bool selectable;

  const StyledLessonText(
    this.text, {
    super.key,
    this.style,
    this.boldColor,
    this.codeColor,
    this.codeBackground,
    this.maxLines,
    this.overflow,
    this.textAlign,
    this.selectable = false,
  });

  static List<LessonTextSegment> parseSegments(String input) {
    if (!input.contains('**') && !input.contains('`')) {
      return [LessonTextSegment(input, LessonSpanKind.plain)];
    }

    final segments = <LessonTextSegment>[];
    final buffer = StringBuffer();
    int i = 0;
    final len = input.length;

    void flushPlain() {
      if (buffer.isNotEmpty) {
        segments.add(LessonTextSegment(buffer.toString(), LessonSpanKind.plain));
        buffer.clear();
      }
    }

    while (i < len) {
      final ch = input[i];

      // Inline code: `...` (does not span newlines)
      if (ch == '`') {
        final closeIdx = input.indexOf('`', i + 1);
        if (closeIdx != -1 && closeIdx > i + 1) {
          final inner = input.substring(i + 1, closeIdx);
          if (!inner.contains('\n')) {
            flushPlain();
            segments.add(LessonTextSegment(inner, LessonSpanKind.code));
            i = closeIdx + 1;
            continue;
          }
        }
      }

      // Bold: **...** (does not span newlines)
      if (ch == '*' && i + 1 < len && input[i + 1] == '*') {
        final closeIdx = input.indexOf('**', i + 2);
        if (closeIdx != -1 && closeIdx > i + 2) {
          final inner = input.substring(i + 2, closeIdx);
          if (!inner.contains('\n')) {
            flushPlain();
            // Strip any nested backticks cleanly if present inside bold text
            final cleaned = inner.replaceAll('`', '');
            segments.add(LessonTextSegment(cleaned, LessonSpanKind.bold));
            i = closeIdx + 2;
            continue;
          }
        }
      }

      buffer.write(ch);
      i++;
    }

    flushPlain();
    return segments;
  }

  /// Removes inline markdown delimiters for plain-text export or search.
  static String stripMarkdown(String input) {
    if (!input.contains('**') && !input.contains('`')) return input;
    return parseSegments(input).map((s) => s.text).join();
  }

  @override
  Widget build(BuildContext context) {
    final baseStyle = style ?? DefaultTextStyle.of(context).style;
    final baseSize = baseStyle.fontSize ?? 13.5;
    final segments = parseSegments(text);

    // Fast path: plain text with no markdown tokens
    if (segments.length == 1 && segments.first.kind == LessonSpanKind.plain) {
      if (selectable) {
        return SelectableText(
          text,
          style: baseStyle,
          maxLines: maxLines,
          textAlign: textAlign,
        );
      }
      return Text(
        text,
        style: baseStyle,
        maxLines: maxLines,
        overflow: overflow,
        textAlign: textAlign,
      );
    }

    final effectiveBoldColor = boldColor ?? AppColors.goldShimmer;
    final effectiveCodeColor = codeColor ?? AppColors.goldLight;
    final effectiveCodeBg =
        codeBackground ?? AppColors.gold.withValues(alpha: 0.16);

    final span = TextSpan(
      style: baseStyle,
      children: segments.map((seg) {
        switch (seg.kind) {
          case LessonSpanKind.bold:
            return TextSpan(
              text: seg.text,
              style: baseStyle.copyWith(
                fontWeight: FontWeight.w800,
                color: effectiveBoldColor,
              ),
            );
          case LessonSpanKind.code:
            return TextSpan(
              text: ' ${seg.text} ',
              style: baseStyle.copyWith(
                fontFamily: 'monospace',
                fontSize: (baseSize * 0.91).clamp(10.0, 24.0),
                fontWeight: FontWeight.w600,
                color: effectiveCodeColor,
                backgroundColor: effectiveCodeBg,
              ),
            );
          case LessonSpanKind.plain:
            return TextSpan(text: seg.text);
        }
      }).toList(),
    );

    if (selectable) {
      return SelectableText.rich(
        span,
        maxLines: maxLines,
        textAlign: textAlign,
      );
    }

    return Text.rich(
      span,
      maxLines: maxLines,
      overflow: overflow,
      textAlign: textAlign,
    );
  }
}
