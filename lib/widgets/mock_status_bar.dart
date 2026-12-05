import 'package:material_ui/material_ui.dart';

/// Декоративная строка состояния для макетов 390 × 844.
class MockStatusBar extends StatelessWidget {
  const MockStatusBar({super.key, this.color = const Color(0xFF24272D)});

  final Color color;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(22, 14, 20, 0),
      child: Row(
        children: [
          Text(
            '9:41',
            style: TextStyle(
              color: color,
              fontSize: 13,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.2,
            ),
          ),
          const Spacer(),
          Icon(Icons.signal_cellular_alt_rounded, size: 15, color: color),
          const SizedBox(width: 5),
          Icon(Icons.wifi_rounded, size: 16, color: color),
          const SizedBox(width: 6),
          Icon(Icons.battery_5_bar_rounded, size: 18, color: color),
        ],
      ),
    );
  }
}
