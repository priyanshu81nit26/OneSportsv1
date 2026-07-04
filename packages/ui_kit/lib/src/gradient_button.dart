import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';

/// Primary pill-shaped CTA with the signature accent gradient + press-scale
/// feedback — docs/10-ui-design-system.md §3/§5, docs/06 premium checklist §2.
class GradientButton extends StatefulWidget {
  const GradientButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.gradient = OSColors.accentGradient,
    this.isLoading = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final Gradient gradient;
  final bool isLoading;

  @override
  State<GradientButton> createState() => _GradientButtonState();
}

class _GradientButtonState extends State<GradientButton> {
  bool _pressed = false;

  bool get _enabled => widget.onPressed != null && !widget.isLoading;

  @override
  Widget build(BuildContext context) {
    final reduceMotion = MediaQuery.maybeDisableAnimationsOf(context) ?? false;

    return GestureDetector(
      onTapDown: _enabled ? (_) => setState(() => _pressed = true) : null,
      onTapCancel: _enabled ? () => setState(() => _pressed = false) : null,
      onTapUp: _enabled ? (_) => setState(() => _pressed = false) : null,
      onTap: widget.onPressed,
      child: AnimatedScale(
        scale: _pressed && !reduceMotion ? OSMotion.pressScale : 1.0,
        duration: OSMotion.fast,
        curve: OSMotion.standard,
        child: Opacity(
          opacity: _enabled ? 1.0 : 0.5,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 16),
            decoration: BoxDecoration(
              gradient: widget.gradient,
              borderRadius: OSRadii.button,
              boxShadow: [
                BoxShadow(
                  color: OSColors.accentGradientStart.withValues(alpha: 0.35),
                  blurRadius: 16,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: Center(
              child: widget.isLoading
                  ? const SizedBox(
                      height: 18,
                      width: 18,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        valueColor: AlwaysStoppedAnimation(Colors.white),
                      ),
                    )
                  : Text(
                      widget.label,
                      style: OSTypography.title(Colors.white),
                    ),
            ),
          ),
        ),
      ),
    );
  }
}
