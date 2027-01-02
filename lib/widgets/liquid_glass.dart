import 'dart:async';
import 'dart:math' as math;
import 'dart:ui';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../theme/app_theme.dart';

/// Shared helper to respect OS reduced-motion accessibility settings.
bool isReducedMotion(BuildContext context) =>
    MediaQuery.maybeOf(context)?.disableAnimations ?? false;

/// iOS-native push route with smooth horizontal parallax swipe-back support.
Route<T> liquidRoute<T>(Widget page) => CupertinoPageRoute<T>(
      builder: (_) => page,
    );

/// Subtle frosted obsidian + warm champagne-gold ambient canvas cached once in
/// a [RepaintBoundary] so scrolling stays locked at 60–120 FPS on Android.
class LiquidAmbientBackground extends StatelessWidget {
  final Widget child;
  final bool animate;

  const LiquidAmbientBackground({
    super.key,
    required this.child,
    this.animate = false,
  });

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: AppColors.background,
      child: Stack(
        fit: StackFit.expand,
        children: [
          const RepaintBoundary(
            child: CustomPaint(
              isComplex: true,
              willChange: false,
              painter: _AmbientOrbsPainter(),
              child: SizedBox.expand(),
            ),
          ),
          child,
        ],
      ),
    );
  }
}

class _AmbientOrbsPainter extends CustomPainter {
  const _AmbientOrbsPainter();

  @override
  void paint(Canvas canvas, Size size) {
    // Primary liquid gold bloom top-right
    final goldCenter = Offset(size.width * 0.80, size.height * 0.11);
    final goldRadius = size.width * 0.85;
    final goldPaint = Paint()
      ..shader = RadialGradient(
        colors: [
          AppColors.gold.withValues(alpha: .24),
          AppColors.goldDark.withValues(alpha: .11),
          Colors.transparent,
        ],
        stops: const [0.0, 0.42, 1.0],
      ).createShader(Rect.fromCircle(center: goldCenter, radius: goldRadius));
    canvas.drawCircle(goldCenter, goldRadius, goldPaint);

    // Soft warm amber refraction bottom-left
    final lowerCenter = Offset(size.width * 0.14, size.height * 0.80);
    final lowerRadius = size.width * 0.78;
    final lowerPaint = Paint()
      ..shader = RadialGradient(
        colors: [
          const Color(0xFF5D4316).withValues(alpha: .26),
          const Color(0xFF1F1608).withValues(alpha: .12),
          Colors.transparent,
        ],
        stops: const [0.0, 0.5, 1.0],
      ).createShader(Rect.fromCircle(center: lowerCenter, radius: lowerRadius));
    canvas.drawCircle(lowerCenter, lowerRadius, lowerPaint);

    // Subtle cool midnight depth mid-left for realistic chromatic separation
    final coolCenter = Offset(size.width * 0.08, size.height * 0.36);
    final coolRadius = size.width * 0.62;
    final coolPaint = Paint()
      ..shader = RadialGradient(
        colors: [
          const Color(0xFF1A293A).withValues(alpha: .18),
          Colors.transparent,
        ],
      ).createShader(Rect.fromCircle(center: coolCenter, radius: coolRadius));
    canvas.drawCircle(coolCenter, coolRadius, coolPaint);
  }

  @override
  bool shouldRepaint(covariant _AmbientOrbsPainter oldDelegate) => false;
}

/// High-performance iOS Liquid Glass translucent container.
/// Uses zero-cost optical gradients & specular hairline borders by default
/// for silky 60–120 FPS scrolling on Android; pass [useBlur]: true only on
/// static/fixed hero chrome where real backdrop refraction is desired.
class LiquidGlassCard extends StatelessWidget {
  final Widget child;
  final double radius;
  final double blur;
  final bool useBlur;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final Color? tintColor;
  final Color? borderColor;
  final double borderWidth;
  final bool goldHighlight;
  final VoidCallback? onTap;

  const LiquidGlassCard({
    super.key,
    required this.child,
    this.radius = AppRadii.lg,
    this.blur = 12,
    this.useBlur = false,
    this.padding,
    this.margin,
    this.tintColor,
    this.borderColor,
    this.borderWidth = 0.9,
    this.goldHighlight = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final borderRadius = BorderRadius.circular(radius);
    final baseTint = tintColor ??
        (goldHighlight
            ? const Color(0xFF281E0E).withValues(alpha: .82)
            : const Color(0xFF141419).withValues(alpha: .78));

    final innerContent = Container(
      padding: padding,
      decoration: BoxDecoration(
        borderRadius: borderRadius,
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: goldHighlight
              ? [
                  const Color(0xFF3E2E14).withValues(alpha: .88),
                  baseTint,
                  const Color(0xFF0E0D0B).withValues(alpha: .90),
                ]
              : [
                  Colors.white.withValues(alpha: .105),
                  baseTint,
                  Colors.white.withValues(alpha: .035),
                ],
        ),
        border: Border.all(
          color: borderColor ??
              (goldHighlight
                  ? AppColors.goldLight.withValues(alpha: .38)
                  : Colors.white.withValues(alpha: .15)),
          width: borderWidth,
        ),
      ),
      child: child,
    );

    Widget glassBody = useBlur
        ? ClipRRect(
            borderRadius: borderRadius,
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: blur, sigmaY: blur),
              child: innerContent,
            ),
          )
        : innerContent;

    if (onTap != null) {
      glassBody = SpringPressable(onTap: onTap!, child: glassBody);
    }

    return Container(
      margin: margin,
      decoration: BoxDecoration(
        borderRadius: borderRadius,
        boxShadow: [
          BoxShadow(
            color: goldHighlight
                ? AppColors.gold.withValues(alpha: .10)
                : Colors.black.withValues(alpha: .28),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: glassBody,
    );
  }
}

/// Tactile iOS-style spring press feedback without shifting surrounding layout.
class SpringPressable extends StatefulWidget {
  final Widget child;
  final VoidCallback onTap;
  final double pressedScale;
  final bool haptic;

  const SpringPressable({
    super.key,
    required this.child,
    required this.onTap,
    this.pressedScale = 0.972,
    this.haptic = true,
  });

  @override
  State<SpringPressable> createState() => _SpringPressableState();
}

class _SpringPressableState extends State<SpringPressable> {
  bool _pressed = false;

  void _setPressed(bool value) {
    if (_pressed == value) return;
    setState(() => _pressed = value);
  }

  @override
  Widget build(BuildContext context) {
    final reduced = isReducedMotion(context);
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTapDown: (_) => _setPressed(true),
      onTapCancel: () => _setPressed(false),
      onTapUp: (_) => _setPressed(false),
      onTap: () {
        if (widget.haptic) HapticFeedback.selectionClick();
        widget.onTap();
      },
      child: AnimatedScale(
        scale: _pressed && !reduced ? widget.pressedScale : 1.0,
        duration: reduced ? Duration.zero : AppMotion.fast,
        curve: AppMotion.iosCurve,
        child: AnimatedOpacity(
          opacity: _pressed ? 0.88 : 1.0,
          duration: reduced ? Duration.zero : AppMotion.fast,
          child: widget.child,
        ),
      ),
    );
  }
}

/// Smooth staggered entrance animation (disabled automatically under reduced motion).
class GlassEntrance extends StatefulWidget {
  final Widget child;
  final int delayMs;
  final double offsetY;

  const GlassEntrance({
    super.key,
    required this.child,
    this.delayMs = 0,
    this.offsetY = 14,
  });

  @override
  State<GlassEntrance> createState() => _GlassEntranceState();
}

class _GlassEntranceState extends State<GlassEntrance>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  late final Animation<double> _opacity;
  late final Animation<Offset> _slide;
  Timer? _delayTimer;
  bool _started = false;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: AppMotion.slow,
    );
    _opacity = CurvedAnimation(parent: _ctrl, curve: AppMotion.iosCurve);
    _slide = Tween<Offset>(
      begin: Offset(0, widget.offsetY / 100),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _ctrl, curve: AppMotion.iosCurve));
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_started) return;
    _started = true;
    if (isReducedMotion(context)) {
      _ctrl.value = 1.0;
    } else if (widget.delayMs == 0) {
      _ctrl.forward();
    } else {
      _delayTimer = Timer(Duration(milliseconds: widget.delayMs), () {
        if (mounted) _ctrl.forward();
      });
    }
  }

  @override
  void dispose() {
    _delayTimer?.cancel();
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _opacity,
      child: SlideTransition(position: _slide, child: widget.child),
    );
  }
}

/// Smoothly animated gold progress bar.
class LiquidProgressBar extends StatelessWidget {
  final double value;
  final Color color;
  final double height;

  const LiquidProgressBar({
    super.key,
    required this.value,
    this.color = AppColors.gold,
    this.height = 6,
  });

  @override
  Widget build(BuildContext context) {
    final clamped = value.clamp(0.0, 1.0);
    final reduced = isReducedMotion(context);
    return ClipRRect(
      borderRadius: BorderRadius.circular(AppRadii.pill),
      child: Container(
        height: height,
        color: Colors.white.withValues(alpha: .10),
        alignment: Alignment.centerLeft,
        child: TweenAnimationBuilder<double>(
          tween: Tween<double>(begin: 0, end: clamped),
          duration: reduced ? Duration.zero : const Duration(milliseconds: 520),
          curve: AppMotion.iosCurve,
          builder: (_, animValue, __) => FractionallySizedBox(
            widthFactor: animValue,
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(AppRadii.pill),
                gradient: LinearGradient(
                  colors: [
                    color.withValues(alpha: .82),
                    AppColors.goldShimmer.withValues(alpha: .92),
                  ],
                ),
                boxShadow: [
                  BoxShadow(
                    color: color.withValues(alpha: .45),
                    blurRadius: 8,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Signature liquid-gold gradient CTA button with tactile spring feedback.
class LiquidGoldButton extends StatelessWidget {
  final String label;
  final IconData? icon;
  final VoidCallback onPressed;
  final Color? accentColor;
  final double height;

  const LiquidGoldButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.accentColor,
    this.height = 50,
  });

  @override
  Widget build(BuildContext context) {
    final start = accentColor ?? AppColors.goldShimmer;
    final end = accentColor != null
        ? Color.lerp(accentColor, Colors.black, 0.2)!
        : AppColors.gold;
    return SpringPressable(
      onTap: onPressed,
      pressedScale: 0.968,
      child: Container(
        height: height,
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [start, end],
          ),
          boxShadow: [
            BoxShadow(
              color: (accentColor ?? AppColors.gold).withValues(alpha: .32),
              blurRadius: 16,
              offset: const Offset(0, 6),
            ),
          ],
          border: Border.all(
            color: Colors.white.withValues(alpha: .42),
            width: 0.8,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (icon != null) ...[
              Icon(icon, color: Colors.black, size: 19),
              const SizedBox(width: 8),
            ],
            Flexible(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: Colors.black,
                  fontSize: 13.5,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.1,
                  fontFamilyFallback: AppText.fallback,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Compact frosted badge/chip pill.
class LiquidPillBadge extends StatelessWidget {
  final String label;
  final Color color;
  final IconData? icon;

  const LiquidPillBadge({
    super.key,
    required this.label,
    this.color = AppColors.goldLight,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: .14),
        borderRadius: BorderRadius.circular(AppRadii.pill),
        border: Border.all(color: color.withValues(alpha: .30), width: 0.8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 11, color: color),
            const SizedBox(width: 4),
          ],
          Text(
            label,
            style: TextStyle(
              color: color,
              fontSize: 10,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.1,
              fontFamilyFallback: AppText.fallback,
            ),
          ),
        ],
      ),
    );
  }
}

/// Circular frosted icon button (>= 44x44dp tap target).
class LiquidIconButton extends StatelessWidget {
  final IconData icon;
  final String tooltip;
  final VoidCallback onTap;
  final Color color;
  final bool active;

  const LiquidIconButton({
    super.key,
    required this.icon,
    required this.tooltip,
    required this.onTap,
    this.color = AppColors.goldLight,
    this.active = false,
  });

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: tooltip,
      child: Tooltip(
        message: tooltip,
        child: SpringPressable(
          onTap: onTap,
          pressedScale: 0.90,
          child: Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: active
                    ? [
                        AppColors.goldLight.withValues(alpha: .30),
                        AppColors.gold.withValues(alpha: .18),
                      ]
                    : [
                        Colors.white.withValues(alpha: .13),
                        Colors.white.withValues(alpha: .05),
                      ],
              ),
              border: Border.all(
                color: active
                    ? AppColors.goldLight.withValues(alpha: .55)
                    : Colors.white.withValues(alpha: .18),
                width: 0.9,
              ),
            ),
            child: Icon(icon, color: color, size: 20),
          ),
        ),
      ),
    );
  }
}

/// Navigation item definition for [LiquidGlassBottomBar].
class LiquidNavItem {
  final IconData icon;
  final IconData selectedIcon;
  final String label;

  const LiquidNavItem({
    required this.icon,
    required this.selectedIcon,
    required this.label,
  });
}

/// Floating iOS 26 Liquid Glass pill bottom navigation bar with a fluid
/// sliding champagne-gold active indicator capsule.
class LiquidGlassBottomBar extends StatelessWidget {
  final List<LiquidNavItem> items;
  final int selectedIndex;
  final ValueChanged<int> onSelected;

  const LiquidGlassBottomBar({
    super.key,
    required this.items,
    required this.selectedIndex,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    final reduced = isReducedMotion(context);
    final bottomPadding = MediaQuery.paddingOf(context).bottom;

    return RepaintBoundary(
      child: Padding(
        padding: EdgeInsets.fromLTRB(16, 0, 16, math.max(12, bottomPadding + 6)),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(32),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
            child: Container(
            height: 66,
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(32),
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.white.withValues(alpha: .13),
                  const Color(0xFF14110D).withValues(alpha: .72),
                ],
              ),
              border: Border.all(
                color: AppColors.goldLight.withValues(alpha: .28),
                width: 1.0,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: .55),
                  blurRadius: 28,
                  offset: const Offset(0, 12),
                ),
                BoxShadow(
                  color: AppColors.gold.withValues(alpha: .08),
                  blurRadius: 20,
                  spreadRadius: -2,
                ),
              ],
            ),
            child: LayoutBuilder(
              builder: (context, constraints) {
                final tabWidth = constraints.maxWidth / items.length;
                return Stack(
                  children: [
                    // Sliding liquid-gold active capsule
                    AnimatedPositioned(
                      duration: reduced ? Duration.zero : AppMotion.nav,
                      curve: AppMotion.iosSpring,
                      left: tabWidth * selectedIndex,
                      top: 0,
                      bottom: 0,
                      width: tabWidth,
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(26),
                          gradient: LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [
                              AppColors.goldLight.withValues(alpha: .28),
                              AppColors.gold.withValues(alpha: .14),
                            ],
                          ),
                          border: Border.all(
                            color: AppColors.goldLight.withValues(alpha: .45),
                            width: 0.9,
                          ),
                        ),
                      ),
                    ),
                    Row(
                      children: items.asMap().entries.map((entry) {
                        final index = entry.key;
                        final item = entry.value;
                        final active = index == selectedIndex;

                        return Expanded(
                          child: Semantics(
                            button: true,
                            selected: active,
                            label: item.label,
                            child: GestureDetector(
                              behavior: HitTestBehavior.opaque,
                              onTap: () {
                                HapticFeedback.selectionClick();
                                onSelected(index);
                              },
                              child: Center(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    AnimatedScale(
                                      scale: active ? 1.08 : 1.0,
                                      duration: reduced
                                          ? Duration.zero
                                          : AppMotion.fast,
                                      curve: AppMotion.iosCurve,
                                      child: Icon(
                                        active ? item.selectedIcon : item.icon,
                                        size: 22,
                                        color: active
                                            ? AppColors.goldShimmer
                                            : AppColors.muted,
                                      ),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      item.label,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                        fontSize: 10,
                                        fontWeight: active
                                            ? FontWeight.w800
                                            : FontWeight.w500,
                                        color: active
                                            ? AppColors.goldShimmer
                                            : AppColors.muted,
                                        fontFamilyFallback: AppText.fallback,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    ),
    );
  }
}

/// Frosted iOS-style AppBar chrome for pushed screens.
PreferredSizeWidget liquidAppBar({
  required String title,
  List<Widget>? actions,
  Widget? leading,
  PreferredSizeWidget? bottom,
}) {
  return AppBar(
    backgroundColor: const Color(0xCC0A0A0D),
    elevation: 0,
    scrolledUnderElevation: 0,
    leading: leading,
    title: Text(
      title,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: const TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.2,
        fontFamilyFallback: AppText.fallback,
      ),
    ),
    actions: actions,
    bottom: bottom,
    flexibleSpace: RepaintBoundary(
      child: ClipRect(
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: Container(
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(color: Colors.white.withValues(alpha: .08)),
              ),
            ),
          ),
        ),
      ),
    ),
  );
}
