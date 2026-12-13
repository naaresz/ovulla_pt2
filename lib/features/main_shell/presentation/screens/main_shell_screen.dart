import 'package:flutter/material.dart';
import 'package:ovulla/core/enums/app_mode.dart';
import 'package:ovulla/features/home/presentation/screens/contraception_home_screen.dart';
import 'package:ovulla/features/home/presentation/screens/menstruation_home_screen.dart';
import 'package:ovulla/features/home/presentation/screens/promil_home_screen.dart';
import 'package:ovulla/features/main_shell/presentation/widgets/bottom_nav.dart';
import 'package:ovulla/features/shared_features/calendar/screens/calendar_screen.dart';
import 'package:ovulla/features/shared_features/community/screens/community_screen.dart';
import 'package:ovulla/features/shared_features/profile/screens/profile_screen.dart';

class MainShellScreen extends StatefulWidget {
  final Map<String, dynamic>? questionnaireData;

  const MainShellScreen({super.key, this.questionnaireData});

  @override
  State<MainShellScreen> createState() => _MainShellScreenState();
}

class _MainShellScreenState extends State<MainShellScreen> {
  int _selectedIndex = 0;
  Map<String, dynamic>? _activeData;
  AppMode? _overrideMode;

  @override
  void initState() {
    super.initState();
    _activeData = widget.questionnaireData == null
        ? null
        : Map<String, dynamic>.from(widget.questionnaireData!);
  }

  Widget _buildHomeByMode(AppMode mode, Map<String, dynamic>? data) {
    switch (mode) {
      case AppMode.menstruasi:
        return MenstruationHomeScreen(questionnaireData: data);
      case AppMode.promil:
        return PromilHomeScreen(questionnaireData: data);
      case AppMode.pencegahan:
        return PencegahanHomeScreen(questionnaireData: data);
    }
  }

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)?.settings.arguments;
    final baseData =
        _activeData ??
        widget.questionnaireData ??
        (args is Map<String, dynamic> ? args : null);

    final AppMode mode =
        _overrideMode ??
        (baseData?['mode'] is AppMode
            ? baseData!['mode'] as AppMode
            : AppMode.menstruasi);

    final List<Widget> pages = [
      _buildHomeByMode(mode, baseData),
      CalendarScreen(
        questionnaireData: baseData,
        onCycleDataUpdated: (updatedMap) {
          setState(() {
            _activeData = updatedMap;
          });
        },
      ),
      const CommunityScreen(),
      ProfileScreen(
        questionnaireData: baseData,
        currentMode: mode,
        onModeChanged: (newMode) {
          setState(() {
            _overrideMode = newMode;
            _activeData = {...?baseData, 'mode': newMode};
          });
        },
        onProfileDataUpdated: (updatedMap) {
          setState(() {
            _activeData = updatedMap;
            if (updatedMap['mode'] is AppMode) {
              _overrideMode = updatedMap['mode'] as AppMode;
            }
          });
        },
      ),
    ];

    return Scaffold(
      extendBody: true,
      backgroundColor: Colors.white,
      body: IndexedStack(index: _selectedIndex, children: pages),
      bottomNavigationBar: OvullaBottomNav(
        currentIndex: _selectedIndex,
        onTap: (index) => setState(() => _selectedIndex = index),
      ),
    );
  }
}