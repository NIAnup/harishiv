import 'package:flutter/material.dart';

import '../../widgets/app_bottom_nav.dart';
import '../jap/jap_view.dart';
import '../mantras/mantras_view.dart';
import '../progress/progress_view.dart';
import '../settings/settings_view.dart';

/// Root shell hosting the 4 primary tabs with a pinned bottom navigation bar.
class MainShellView extends StatefulWidget {
  const MainShellView({
    super.key,
    this.initialTab = 0,
  });

  final int initialTab;

  @override
  State<MainShellView> createState() => _MainShellViewState();
}

class _MainShellViewState extends State<MainShellView> {
  late int _currentIndex = widget.initialTab;

  static const List<Widget> _tabs = [
    JapView(),
    MantrasView(),
    ProgressView(),
    SettingsView(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: _tabs,
      ),
      bottomNavigationBar: AppBottomNav(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
      ),
    );
  }
}
