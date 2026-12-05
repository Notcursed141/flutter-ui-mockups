import 'package:material_ui/material_ui.dart';

/// Миниатюра полноценного экрана 390 × 844 внутри карточки галереи.
class MockupThumb extends StatelessWidget {
  const MockupThumb({super.key, required this.child, this.height = 230});

  final Widget child;
  final double height;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: const BorderRadius.vertical(top: Radius.circular(26)),
      child: SizedBox(
        height: height,
        width: double.infinity,
        child: FittedBox(
          fit: BoxFit.cover,
          alignment: Alignment.topCenter,
          child: SizedBox(
            width: 390,
            height: 844,
            child: IgnorePointer(child: child),
          ),
        ),
      ),
    );
  }
}
