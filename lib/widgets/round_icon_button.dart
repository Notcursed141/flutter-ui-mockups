import 'package:material_ui/material_ui.dart';

/// Круглая/скруглённая кнопка с иконкой, используемая в шапках макетов.
class RoundIconButton extends StatelessWidget {
  const RoundIconButton({
    super.key,
    required this.icon,
    this.onTap,
    this.background = Colors.white,
    this.foreground = const Color(0xFF24272D),
    this.size = 46,
    this.iconSize = 20,
    this.radius = 16,
    this.border,
    this.shadow = false,
  });

  final IconData icon;
  final VoidCallback? onTap;
  final Color background;
  final Color foreground;
  final double size;
  final double iconSize;
  final double radius;
  final Border? border;
  final bool shadow;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(radius),
        border: border,
        boxShadow: shadow
            ? [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.08),
                  blurRadius: 14,
                  offset: const Offset(0, 6),
                ),
              ]
            : null,
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(radius),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Icon(icon, color: foreground, size: iconSize),
        ),
      ),
    );
  }
}
