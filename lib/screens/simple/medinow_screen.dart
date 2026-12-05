import 'package:material_ui/material_ui.dart';

import '../../widgets/mock_status_bar.dart';
import '../../widgets/round_icon_button.dart';

/// Простой макет №1 — экран входа в приложение для медитации.
class MedinowScreen extends StatelessWidget {
  const MedinowScreen({super.key});

  static const Color _deep = Color(0xFF0B7F8C);
  static const Color _teal = Color(0xFF22B8C4);

  void _demo(BuildContext context, String label) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(content: Text('$label — демонстрационный экран')),
      );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 390,
      height: 844,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [_deep, _teal],
        ),
      ),
      child: Stack(
        children: [
          Positioned(
            top: -120,
            right: -90,
            child: _blob(270, Colors.white.withValues(alpha: 0.055)),
          ),
          Positioned(
            top: 56,
            right: -26,
            child: Container(
              width: 92,
              height: 92,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: Colors.white.withValues(alpha: 0.14),
                  width: 1.2,
                ),
              ),
            ),
          ),
          Positioned(
            bottom: 120,
            left: -90,
            child: _blob(230, Colors.white.withValues(alpha: 0.05)),
          ),
          const Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: MockStatusBar(color: Colors.white),
          ),
          Positioned(
            top: 52,
            left: 20,
            child: RoundIconButton(
              icon: Icons.arrow_back_ios_new_rounded,
              background: Colors.white.withValues(alpha: 0.14),
              foreground: Colors.white,
              size: 42,
              iconSize: 18,
              onTap: () => Navigator.maybePop(context),
            ),
          ),
          Positioned(
            top: 60,
            left: 0,
            right: 0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.spa_rounded, color: Colors.white, size: 20),
                const SizedBox(width: 7),
                Text(
                  'medinow',
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.96),
                    fontSize: 22,
                    fontWeight: FontWeight.w700,
                    letterSpacing: -0.6,
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            top: 56,
            right: 20,
            child: Container(
              width: 44,
              height: 34,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.14),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                'EN',
                style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.9),
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.8,
                ),
              ),
            ),
          ),
          Positioned(
            top: 120,
            left: 24,
            right: 74,
            child: Text(
              'Find your\ninner calm.',
              style: TextStyle(
                color: Colors.white,
                fontSize: 50,
                height: 0.98,
                fontWeight: FontWeight.w800,
                letterSpacing: -2.2,
              ),
            ),
          ),
          Positioned(
            top: 232,
            left: 24,
            right: 92,
            child: Text(
              'Meditate with us — ten quiet minutes a day.',
              style: TextStyle(
                color: Colors.white.withValues(alpha: 0.78),
                fontSize: 16,
                height: 1.35,
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
          Positioned(
            top: 300,
            left: 24,
            right: 24,
            child: Container(
              height: 52,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
              ),
              child: Row(
                children: [
                  _stat('10 min', 'daily'),
                  _divider(),
                  _stat('4.9', 'rating'),
                  _divider(),
                  _stat('24k', 'members'),
                ],
              ),
            ),
          ),
          Positioned(
            top: 372,
            left: 24,
            right: 24,
            child: Column(
              children: [
                _AuthButton(
                  icon: Icons.apple,
                  label: 'Continue with Apple',
                  background: Colors.white,
                  foreground: const Color(0xFF0D3C43),
                  onTap: () => _demo(context, 'Apple'),
                ),
                const SizedBox(height: 10),
                _AuthButton(
                  icon: Icons.mail_outline_rounded,
                  label: 'Continue with Email',
                  background: Colors.white.withValues(alpha: 0.14),
                  foreground: Colors.white,
                  border: Border.all(
                    color: Colors.white.withValues(alpha: 0.28),
                  ),
                  onTap: () => _demo(context, 'Email'),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  height: 42,
                  child: Material(
                    color: Colors.transparent,
                    child: InkWell(
                      borderRadius: BorderRadius.circular(16),
                      onTap: () => _demo(context, 'Google'),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            width: 26,
                            height: 26,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.18),
                              shape: BoxShape.circle,
                            ),
                            child: const Text(
                              'G',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 14,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          const Text(
                            'Continue with Google',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            top: 560,
            left: 0,
            right: 0,
            bottom: 0,
            child: ClipRRect(
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(44),
              ),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.asset(
                    'assets/meditation_person.png',
                    fit: BoxFit.cover,
                    alignment: Alignment.topCenter,
                  ),
                  DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.center,
                        colors: [_deep, _deep.withValues(alpha: 0.0)],
                      ),
                    ),
                  ),
                  Positioned(
                    left: 24,
                    bottom: 18,
                    child: Text(
                      'BREATHE  ·  RELAX  ·  REPEAT',
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.55),
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 1.6,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _blob(double size, Color color) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
  }

  Widget _divider() {
    return Container(
      width: 1,
      height: 24,
      color: Colors.white.withValues(alpha: 0.16),
    );
  }

  Widget _stat(String value, String label) {
    return Expanded(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 1),
          Text(
            label,
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.6),
              fontSize: 10,
            ),
          ),
        ],
      ),
    );
  }
}

class _AuthButton extends StatelessWidget {
  const _AuthButton({
    required this.icon,
    required this.label,
    required this.background,
    required this.foreground,
    required this.onTap,
    this.border,
  });

  final IconData icon;
  final String label;
  final Color background;
  final Color foreground;
  final VoidCallback onTap;
  final Border? border;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 58,
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(19),
        border: border,
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(19),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: foreground, size: 22),
              const SizedBox(width: 9),
              Text(
                label,
                style: TextStyle(
                  color: foreground,
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  letterSpacing: -0.2,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
