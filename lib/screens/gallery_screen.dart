import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';
import '../widgets/mockup_thumb.dart';
import '../widgets/mockup_viewer.dart';
import 'complex/course_screen.dart';
import 'complex/popular_menu_screen.dart';
import 'simple/deep_relax_screen.dart';
import 'simple/medinow_screen.dart';

/// Главная страница-галерея: две вкладки — простые и сложные макеты.
class GalleryScreen extends StatefulWidget {
  const GalleryScreen({super.key, this.initialLevel = 0});

  final int initialLevel;

  @override
  State<GalleryScreen> createState() => _GalleryScreenState();
}

class _GalleryScreenState extends State<GalleryScreen> {
  late int _level = widget.initialLevel.clamp(0, 1);

  static const List<_MockupEntry> _simpleMockups = [
    _MockupEntry(
      number: '01',
      title: 'Medinow',
      description: 'Экран входа в приложение для медитации: градиент, иллюстрация и кнопки авторизации.',
      tags: ['Stack', 'Positioned', 'Image.asset'],
      accent: AppTheme.teal,
      icon: Icons.spa_rounded,
      screen: MedinowScreen(),
    ),
    _MockupEntry(
      number: '02',
      title: 'Deep Relax',
      description: 'Карточка медитационной сессии с обложкой, описанием, метаданными и списком практик.',
      tags: ['ListView', 'Column', 'InkWell'],
      accent: Color(0xFF40AFB3),
      icon: Icons.self_improvement_rounded,
      screen: DeepRelaxScreen(),
    ),
  ];

  static const List<_MockupEntry> _complexMockups = [
    _MockupEntry(
      number: '03',
      title: 'Popular Menu',
      description: 'Каталог блюд с поиском, фильтрами, избранным, счётчиком корзины и нижней навигацией.',
      tags: ['TextField', 'StatefulWidget', 'BottomSheet'],
      accent: AppTheme.coral,
      icon: Icons.restaurant_menu_rounded,
      screen: PopularMenuScreen(),
      complex: true,
    ),
    _MockupEntry(
      number: '04',
      title: '3D Design Basic',
      description: 'Страница курса: hero-баннер, статистика, прогресс, раскрываемый список уроков и запись.',
      tags: ['LinearProgressIndicator', 'ModalBottomSheet', 'Animation'],
      accent: AppTheme.indigo,
      icon: Icons.school_rounded,
      screen: CourseScreen(),
      complex: true,
    ),
  ];

  List<_MockupEntry> get _items =>
      _level == 0 ? _simpleMockups : _complexMockups;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE4DED2),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 430),
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: AppTheme.background,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.18),
                  blurRadius: 40,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: SafeArea(
              bottom: false,
              child: Column(
                children: [
                  _buildHeader(),
                  _buildSwitcher(),
                  const SizedBox(height: 10),
                  Expanded(
                    child: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 240),
                      switchInCurve: Curves.easeOut,
                      switchOutCurve: Curves.easeIn,
                      child: SingleChildScrollView(
                        key: ValueKey<int>(_level),
                        padding: const EdgeInsets.fromLTRB(20, 4, 20, 26),
                        child: _buildList(),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 46,
                height: 46,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [AppTheme.teal, AppTheme.indigo],
                  ),
                ),
                child: const Icon(
                  Icons.auto_awesome_rounded,
                  color: Colors.white,
                  size: 23,
                ),
              ),
              const SizedBox(width: 11),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'MOCKUP LAB',
                      style: TextStyle(
                        color: AppTheme.muted,
                        fontSize: 9,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 1.9,
                      ),
                    ),
                    SizedBox(height: 2),
                    Text(
                      'Flutter · практическая работа',
                      style: TextStyle(
                        color: AppTheme.ink,
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        letterSpacing: -0.2,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 7,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppTheme.line),
                ),
                child: const Row(
                  children: [
                    Icon(
                      Icons.grid_view_rounded,
                      size: 13,
                      color: AppTheme.muted,
                    ),
                    SizedBox(width: 5),
                    Text(
                      '4 экрана',
                      style: TextStyle(
                        color: AppTheme.muted,
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          const Text(
            'Коллекция\nинтерфейсов',
            style: TextStyle(
              color: AppTheme.ink,
              fontSize: 35,
              height: 0.97,
              fontWeight: FontWeight.w800,
              letterSpacing: -1.7,
            ),
          ),
          const SizedBox(height: 9),
          const Text(
            'Два уровня сложности. Нажмите на карточку, чтобы открыть макет целиком.',
            style: TextStyle(
              color: AppTheme.muted,
              fontSize: 12.5,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSwitcher() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
      child: Container(
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: const Color(0xFFE8E2D7),
          borderRadius: BorderRadius.circular(19),
        ),
        child: Row(
          children: [
            _buildSwitchTab(
              index: 0,
              icon: Icons.auto_awesome_rounded,
              label: 'Простые',
              count: _simpleMockups.length,
            ),
            _buildSwitchTab(
              index: 1,
              icon: Icons.layers_rounded,
              label: 'Сложные',
              count: _complexMockups.length,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSwitchTab({
    required int index,
    required IconData icon,
    required String label,
    required int count,
  }) {
    final bool selected = _level == index;
    return Expanded(
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(16),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: () => setState(() => _level = index),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 220),
            curve: Curves.easeOut,
            height: 44,
            decoration: BoxDecoration(
              color: selected ? Colors.white : Colors.transparent,
              borderRadius: BorderRadius.circular(16),
              boxShadow: selected
                  ? [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.07),
                        blurRadius: 12,
                        offset: const Offset(0, 4),
                      ),
                    ]
                  : null,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  icon,
                  size: 16,
                  color: selected ? AppTheme.ink : AppTheme.muted,
                ),
                const SizedBox(width: 6),
                Text(
                  label,
                  style: TextStyle(
                    color: selected ? AppTheme.ink : AppTheme.muted,
                    fontSize: 12.5,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(width: 6),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 5,
                    vertical: 1,
                  ),
                  decoration: BoxDecoration(
                    color: selected
                        ? AppTheme.teal.withValues(alpha: 0.13)
                        : Colors.black.withValues(alpha: 0.05),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    '$count',
                    style: TextStyle(
                      color: selected ? AppTheme.teal : AppTheme.muted,
                      fontSize: 9,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildList() {
    final bool simple = _level == 0;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              simple ? 'Простые макеты' : 'Сложные макеты',
              style: const TextStyle(
                color: AppTheme.ink,
                fontSize: 18,
                fontWeight: FontWeight.w800,
                letterSpacing: -0.6,
              ),
            ),
            const Spacer(),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(9),
                border: Border.all(color: AppTheme.line),
              ),
              child: Text(
                '${_items.length} экрана',
                style: const TextStyle(
                  color: AppTheme.muted,
                  fontSize: 9.5,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        Text(
          simple
              ? 'Основа интерфейса: компоновка, изображения, кнопки и навигация.'
              : 'Интерактивные экраны: поиск, фильтры, состояние и анимации.',
          style: const TextStyle(
            color: AppTheme.muted,
            fontSize: 11.5,
            height: 1.35,
          ),
        ),
        const SizedBox(height: 14),
        ..._items.map(
          (_MockupEntry entry) => Padding(
            padding: const EdgeInsets.only(bottom: 14),
            child: _MockupCard(entry: entry, onTap: () => _openMockup(entry)),
          ),
        ),
        _InfoCard(complex: !simple),
        const SizedBox(height: 14),
        const Center(
          child: Text(
            'FLUTTER 3.50  ·  MATERIAL 3  ·  390 × 844',
            style: TextStyle(
              color: Color(0xFFA39D91),
              fontSize: 8,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.1,
            ),
          ),
        ),
      ],
    );
  }

  void _openMockup(_MockupEntry entry) {
    Navigator.of(context).push(
      PageRouteBuilder<void>(
        transitionDuration: const Duration(milliseconds: 320),
        pageBuilder: (
          BuildContext context,
          Animation<double> animation,
          Animation<double> secondaryAnimation,
        ) => MockupViewer(title: entry.title, child: entry.screen),
        transitionsBuilder:
            (
              BuildContext context,
              Animation<double> animation,
              Animation<double> secondaryAnimation,
              Widget child,
            ) {
              final Animation<double> curved = CurvedAnimation(
                parent: animation,
                curve: Curves.easeOutCubic,
              );
              return FadeTransition(
                opacity: curved,
                child: SlideTransition(
                  position: Tween<Offset>(
                    begin: const Offset(0, 0.035),
                    end: Offset.zero,
                  ).animate(curved),
                  child: child,
                ),
              );
            },
      ),
    );
  }
}

class _MockupCard extends StatelessWidget {
  const _MockupCard({required this.entry, required this.onTap});

  final _MockupEntry entry;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(26),
        border: Border.all(color: AppTheme.line),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.045),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(26),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                children: [
                  MockupThumb(child: entry.screen),
                  Positioned(
                    left: 12,
                    top: 12,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 9,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.93),
                        borderRadius: BorderRadius.circular(9),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.08),
                            blurRadius: 8,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 5,
                            height: 5,
                            decoration: BoxDecoration(
                              color: entry.accent,
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: 5),
                          Text(
                            entry.complex ? 'COMPLEX' : 'SIMPLE',
                            style: const TextStyle(
                              color: AppTheme.ink,
                              fontSize: 8,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 0.8,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Positioned(
                    right: 12,
                    top: 12,
                    child: Container(
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.93),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.arrow_outward_rounded,
                        color: AppTheme.ink,
                        size: 16,
                      ),
                    ),
                  ),
                  Positioned(
                    left: 0,
                    right: 0,
                    bottom: 0,
                    child: Container(
                      height: 44,
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [Colors.transparent, Colors.white],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(14, 4, 14, 0),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 38,
                      height: 38,
                      decoration: BoxDecoration(
                        color: entry.accent.withValues(alpha: 0.13),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(entry.icon, color: entry.accent, size: 19),
                    ),
                    const SizedBox(width: 11),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  entry.title,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    color: AppTheme.ink,
                                    fontSize: 19,
                                    fontWeight: FontWeight.w800,
                                    letterSpacing: -0.6,
                                  ),
                                ),
                              ),
                              Text(
                                entry.number,
                                style: TextStyle(
                                  color: entry.accent,
                                  fontSize: 10,
                                  fontWeight: FontWeight.w800,
                                  letterSpacing: 0.8,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 3),
                          Text(
                            entry.description,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: AppTheme.muted,
                              fontSize: 11,
                              height: 1.35,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(14, 10, 14, 14),
                child: Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: entry.tags
                      .map(
                        (String tag) => Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFFF5F2EC),
                            borderRadius: BorderRadius.circular(7),
                          ),
                          child: Text(
                            tag,
                            style: const TextStyle(
                              color: Color(0xFF888175),
                              fontSize: 8.5,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      )
                      .toList(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  const _InfoCard({required this.complex});

  final bool complex;

  List<String> get _features => complex
      ? const [
          'Поиск и фильтрация списка в реальном времени',
          'Избранное, счётчик корзины и нижняя навигация',
          'Bottom sheet с сортировкой и фильтрами',
          'Прогресс уроков, анимации и CTA-кнопка',
        ]
      : const [
          'Базовая компоновка Stack, Column и Positioned',
          'Градиенты, изображения и скругления',
          'Кнопки авторизации и списки элементов',
          'Переходы между экранами галереи',
        ];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppTheme.ink,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 30,
                height: 30,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(9),
                ),
                child: Icon(
                  complex ? Icons.bolt_rounded : Icons.school_outlined,
                  color: complex ? AppTheme.pink : const Color(0xFF8BD8DE),
                  size: 17,
                ),
              ),
              const SizedBox(width: 9),
              Text(
                complex ? 'Продвинутые элементы' : 'Что отработано',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.3,
                ),
              ),
            ],
          ),
          const SizedBox(height: 13),
          ..._features.map(
            (String feature) => Padding(
              padding: const EdgeInsets.only(bottom: 9),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Padding(
                    padding: EdgeInsets.only(top: 1),
                    child: Icon(
                      Icons.check_circle_rounded,
                      color: Color(0xFF5ED0B5),
                      size: 14,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      feature,
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.72),
                        fontSize: 10.5,
                        height: 1.35,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 4),
          Container(height: 1, color: Colors.white.withValues(alpha: 0.1)),
          const SizedBox(height: 10),
          Text(
            'Все четыре макета собраны вручную на стандартных виджетах Flutter — без сторонних UI-библиотек.',
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.38),
              fontSize: 9.5,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }
}

class _MockupEntry {
  const _MockupEntry({
    required this.number,
    required this.title,
    required this.description,
    required this.tags,
    required this.accent,
    required this.icon,
    required this.screen,
    this.complex = false,
  });

  final String number;
  final String title;
  final String description;
  final List<String> tags;
  final Color accent;
  final IconData icon;
  final Widget screen;
  final bool complex;
}
