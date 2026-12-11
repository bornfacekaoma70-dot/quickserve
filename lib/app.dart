import 'package:flutter/material.dart';
import 'core/theme/app_theme.dart';
import 'features/dev/component_gallery_screen.dart';

class QuickServeApp extends StatelessWidget {
  const QuickServeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'QuickServe',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      // Temporary: replaced by go_router in Phase 1C.
      home: const ComponentGalleryScreen(),
    );
  }
}