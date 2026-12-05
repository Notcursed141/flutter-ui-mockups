import 'package:material_ui/material_ui.dart';

import 'screens/gallery_screen.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const MockupLabApp());
}

class MockupLabApp extends StatelessWidget {
  const MockupLabApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mockup Lab',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      home: const GalleryScreen(),
    );
  }
}
