import 'package:material_ui/material_ui.dart';

import '../../widgets/mock_status_bar.dart';
import '../../widgets/round_icon_button.dart';

/// Сложный макет №2 — страница курса с прогрессом, уроками и записью.
class CourseScreen extends StatefulWidget {
  const CourseScreen({super.key});

  @override
  State<CourseScreen> createState() => _CourseScreenState();
}

class _CourseScreenState extends State<CourseScreen> {
  static const Color _ink = Color(0xFF2D3035);
  static const Color _indigo = Color(0xFF4E5AE2);

  bool _saved = false;
  bool _showAllLessons = false;
  final Set<int> _completed = <int>{0};

  @override
  Widget build(BuildContext context) {
    final List<_Lesson> visibleLessons = _showAllLessons
        ? _lessons
        : _lessons.take(3).toList();

    return Container(
      width: 390,
      height: 844,
      color: const Color(0xFFEEF0F5),
      child: Column(
        children: [
          const MockStatusBar(),
          _buildHeader(),
          const SizedBox(height: 10),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.only(bottom: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildHero(),
                  const Padding(
                    padding: EdgeInsets.fromLTRB(20, 16, 20, 0),
                    child: Text(
                      '3D Design Basic',
                      style: TextStyle(
                        color: _ink,
                        fontSize: 31,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -1.3,
                      ),
                    ),
                  ),
                  const Padding(
                    padding: EdgeInsets.fromLTRB(20, 5, 20, 0),
                    child: Text(
                      'Design · Beginner · 20 hours',
                      style: TextStyle(
                        color: Color(0xFF7E838B),
                        fontSize: 11.5,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 14, 20, 0),
                    child: Row(
                      children: const [
                        Expanded(
                          child: _StatCard(
                            icon: Icons.people_alt_rounded,
                            value: '4,569',
                            label: 'students',
                          ),
                        ),
                        SizedBox(width: 8),
                        Expanded(
                          child: _StatCard(
                            icon: Icons.star_rounded,
                            value: '4.9',
                            label: 'rating',
                            iconColor: Color(0xFFE8A93C),
                          ),
                        ),
                        SizedBox(width: 8),
                        Expanded(
                          child: _StatCard(
                            icon: Icons.play_circle_fill_rounded,
                            value: '20h',
                            label: 'video',
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Padding(
                    padding: EdgeInsets.fromLTRB(20, 14, 24, 0),
                    child: Text(
                      'In this course you will learn how to build a space to a 3-dimensional product. There are 24 premium learning videos for you.',
                      style: TextStyle(
                        color: Color(0xFF656A72),
                        fontSize: 13.5,
                        height: 1.45,
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
                    child: _buildProgressCard(),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 14, 20, 8),
                    child: Row(
                      children: [
                        const Text(
                          'Lessons',
                          style: TextStyle(
                            color: _ink,
                            fontSize: 18,
                            fontWeight: FontWeight.w800,
                            letterSpacing: -0.5,
                          ),
                        ),
                        const SizedBox(width: 6),
                        Text(
                          '${_lessons.length}',
                          style: const TextStyle(
                            color: Color(0xFF9A9FA7),
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const Spacer(),
                        TextButton(
                          onPressed: () => setState(
                            () => _showAllLessons = !_showAllLessons,
                          ),
                          style: TextButton.styleFrom(
                            foregroundColor: _indigo,
                            padding: EdgeInsets.zero,
                            minimumSize: const Size(50, 28),
                            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          ),
                          child: Text(
                            _showAllLessons ? 'Show less' : 'See all',
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  ...List<Widget>.generate(visibleLessons.length, (int index) {
                    final int realIndex = _lessons.indexOf(
                      visibleLessons[index],
                    );
                    final _Lesson lesson = visibleLessons[index];
                    return _LessonTile(
                      lesson: lesson,
                      completed: _completed.contains(realIndex),
                      onTap: () => _toggleLesson(realIndex, lesson.title),
                    );
                  }),
                ],
              ),
            ),
          ),
          _buildEnrollBar(),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(18, 10, 18, 0),
      child: Row(
        children: [
          RoundIconButton(
            icon: Icons.arrow_back_ios_new_rounded,
            background: Colors.white,
            size: 44,
            iconSize: 18,
            onTap: () => Navigator.maybePop(context),
          ),
          const SizedBox(width: 12),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Course details',
                  style: TextStyle(
                    color: _ink,
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.5,
                  ),
                ),
                SizedBox(height: 2),
                Text(
                  'Design & creativity',
                  style: TextStyle(color: Color(0xFF8A8E94), fontSize: 10.5),
                ),
              ],
            ),
          ),
          RoundIconButton(
            icon: _saved
                ? Icons.bookmark_rounded
                : Icons.bookmark_border_rounded,
            background: _saved ? const Color(0xFFE5E8FA) : Colors.white,
            foreground: _saved ? _indigo : _ink,
            size: 44,
            iconSize: 21,
            onTap: () {
              setState(() => _saved = !_saved);
              _toast(
                _saved
                    ? 'Курс добавлен в избранное'
                    : 'Курс убран из избранного',
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildHero() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(25),
        child: SizedBox(
          height: 188,
          width: double.infinity,
          child: Stack(
            fit: StackFit.expand,
            children: [
              Image.asset('assets/course_abstract.png', fit: BoxFit.cover),
              DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.black.withValues(alpha: 0.08),
                      Colors.transparent,
                      Colors.black.withValues(alpha: 0.45),
                    ],
                    stops: const [0, 0.45, 1],
                  ),
                ),
              ),
              Positioned(
                top: 14,
                left: 14,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 11,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Row(
                    children: [
                      Icon(
                        Icons.local_fire_department_rounded,
                        color: Color(0xFFEB6D78),
                        size: 13,
                      ),
                      SizedBox(width: 4),
                      Text(
                        'BEST SELLER',
                        style: TextStyle(
                          color: _ink,
                          fontSize: 8.5,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 0.7,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Center(
                child: Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.92),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.play_arrow_rounded,
                    color: _indigo,
                    size: 29,
                  ),
                ),
              ),
              const Positioned(
                left: 15,
                bottom: 13,
                child: Text(
                  '24 lessons · 20 hours',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 11.5,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProgressCard() {
    final double progress = _completed.length / _lessons.length;
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFE5E8FA),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        children: [
          Row(
            children: [
              const Icon(Icons.auto_graph_rounded, color: _indigo, size: 17),
              const SizedBox(width: 7),
              const Text(
                'Your progress',
                style: TextStyle(
                  color: _ink,
                  fontSize: 12.5,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const Spacer(),
              Text(
                '${_completed.length} / ${_lessons.length}',
                style: const TextStyle(
                  color: _indigo,
                  fontSize: 11.5,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          ClipRRect(
            borderRadius: BorderRadius.circular(3),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 6,
              backgroundColor: Colors.white.withValues(alpha: 0.85),
              valueColor: const AlwaysStoppedAnimation<Color>(_indigo),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEnrollBar() {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 13, 20, 14),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.07),
            blurRadius: 18,
            offset: const Offset(0, -6),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Row(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text(
                  'TOTAL PRICE',
                  style: TextStyle(
                    color: Color(0xFF9A9FA7),
                    fontSize: 8.5,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1.1,
                  ),
                ),
                SizedBox(height: 2),
                Text(
                  '\$24.99',
                  style: TextStyle(
                    color: _ink,
                    fontSize: 23,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.8,
                  ),
                ),
              ],
            ),
            const Spacer(),
            SizedBox(
              width: 174,
              height: 52,
              child: FilledButton(
                onPressed: _openEnrollSheet,
                style: FilledButton.styleFrom(
                  backgroundColor: _indigo,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(17),
                  ),
                  padding: EdgeInsets.zero,
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Enroll now',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    SizedBox(width: 7),
                    Icon(
                      Icons.arrow_forward_rounded,
                      color: Colors.white,
                      size: 18,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _openEnrollSheet() async {
    await showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (BuildContext sheetContext) {
        return Container(
          padding: const EdgeInsets.fromLTRB(22, 12, 22, 26),
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 42,
                height: 4,
                decoration: BoxDecoration(
                  color: const Color(0xFFE2E5E7),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: 20),
              Container(
                width: 58,
                height: 58,
                decoration: const BoxDecoration(
                  color: Color(0xFFE5E8FA),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.school_rounded,
                  color: _indigo,
                  size: 28,
                ),
              ),
              const SizedBox(height: 14),
              const Text(
                'Ready to start?',
                style: TextStyle(
                  color: _ink,
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.8,
                ),
              ),
              const SizedBox(height: 5),
              const Text(
                '24 lessons · lifetime access · certificate',
                textAlign: TextAlign.center,
                style: TextStyle(color: Color(0xFF8A8E94), fontSize: 12),
              ),
              const SizedBox(height: 18),
              SizedBox(
                width: double.infinity,
                height: 52,
                child: FilledButton(
                  onPressed: () => Navigator.pop(sheetContext),
                  style: FilledButton.styleFrom(
                    backgroundColor: _indigo,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(17),
                    ),
                  ),
                  child: const Text(
                    'Confirm enrollment · \$24.99',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 13.5,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Демонстрационный экран, оплата не выполняется',
                style: TextStyle(color: Color(0xFFA5A9B0), fontSize: 10),
              ),
            ],
          ),
        );
      },
    );

    if (!mounted) {
      return;
    }
    _toast('Вы записаны на курс «3D Design Basic»');
  }

  void _toggleLesson(int index, String title) {
    setState(() {
      if (!_completed.add(index)) {
        _completed.remove(index);
      }
    });
    _toast(
      _completed.contains(index)
          ? 'Урок «$title» отмечен как пройденный'
          : 'Отметка снята: «$title»',
    );
  }

  void _toast(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.icon,
    required this.value,
    required this.label,
    this.iconColor = const Color(0xFF4E5AE2),
  });

  final IconData icon;
  final String value;
  final String label;
  final Color iconColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 54,
      padding: const EdgeInsets.symmetric(horizontal: 9),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Icon(icon, color: iconColor, size: 16),
          const SizedBox(width: 6),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  value,
                  style: const TextStyle(
                    color: _CourseScreenState._ink,
                    fontSize: 12.5,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                Text(
                  label,
                  style: const TextStyle(
                    color: Color(0xFF9A9FA7),
                    fontSize: 8.5,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _LessonTile extends StatelessWidget {
  const _LessonTile({
    required this.lesson,
    required this.completed,
    required this.onTap,
  });

  final _Lesson lesson;
  final bool completed;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 8),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        decoration: BoxDecoration(
          color: completed ? const Color(0xFFF5F6FF) : Colors.white,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Material(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(16),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: onTap,
            child: Padding(
              padding: const EdgeInsets.all(9),
              child: Row(
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(13),
                      gradient: LinearGradient(colors: lesson.colors),
                    ),
                    child: Icon(lesson.icon, color: Colors.white, size: 23),
                  ),
                  const SizedBox(width: 11),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          lesson.title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: _CourseScreenState._ink,
                            fontSize: 13.5,
                            fontWeight: FontWeight.w700,
                            letterSpacing: -0.2,
                          ),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          lesson.duration,
                          style: const TextStyle(
                            color: Color(0xFF8A8E94),
                            fontSize: 10.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    width: 30,
                    height: 30,
                    decoration: BoxDecoration(
                      color: completed
                          ? const Color(0xFF4E5AE2)
                          : const Color(0xFFF0F2F7),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      completed
                          ? Icons.check_rounded
                          : Icons.play_arrow_rounded,
                      color: completed ? Colors.white : const Color(0xFF8A8E94),
                      size: 17,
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
}

class _Lesson {
  const _Lesson({
    required this.title,
    required this.duration,
    required this.colors,
    required this.icon,
  });

  final String title;
  final String duration;
  final List<Color> colors;
  final IconData icon;
}

const List<_Lesson> _lessons = [
  _Lesson(
    title: 'Introduction to 3D',
    duration: '20 min · Getting started',
    colors: [Color(0xFF8C5CFF), Color(0xFF5C91FF)],
    icon: Icons.view_in_ar_rounded,
  ),
  _Lesson(
    title: 'Shapes and forms',
    duration: '32 min · Basics',
    colors: [Color(0xFFED8C68), Color(0xFFE8B45C)],
    icon: Icons.category_rounded,
  ),
  _Lesson(
    title: 'Light and materials',
    duration: '28 min · Rendering',
    colors: [Color(0xFF37B5A8), Color(0xFF5AD0A5)],
    icon: Icons.light_mode_rounded,
  ),
  _Lesson(
    title: 'Camera and composition',
    duration: '24 min · Scene setup',
    colors: [Color(0xFF5B7CFA), Color(0xFF8C9EFF)],
    icon: Icons.camera_rounded,
  ),
  _Lesson(
    title: 'Product animation',
    duration: '38 min · Motion',
    colors: [Color(0xFFE269A8), Color(0xFFF09CBC)],
    icon: Icons.movie_creation_rounded,
  ),
  _Lesson(
    title: 'Final project',
    duration: '1 h 10 min · Practice',
    colors: [Color(0xFF3C4356), Color(0xFF6F7B96)],
    icon: Icons.workspace_premium_rounded,
  ),
];
