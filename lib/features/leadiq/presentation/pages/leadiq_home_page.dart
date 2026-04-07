import 'package:finance_app_demo/core/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../widgets/leadiq_app_bar.dart';
import '../widgets/greeting_header.dart';
import '../widgets/ai_insight_card.dart';
import '../widgets/metrics_row.dart';
import '../widgets/quick_actions_section.dart';
import '../widgets/recent_activity_section.dart';
import '../widgets/leadiq_bottom_nav_bar.dart';

class LeadiqHomePage extends StatefulWidget {
  const LeadiqHomePage({super.key});

  @override
  State<LeadiqHomePage> createState() => _LeadiqHomePageState();
}

class _LeadiqHomePageState extends State<LeadiqHomePage> {
  late ScrollController _scrollController;
  bool _isScrolled = false;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    final scrolled = _scrollController.offset > 20;
    if (scrolled != _isScrolled) {
      setState(() {
        _isScrolled = scrolled;
      });
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(statusBarBrightness: Brightness.light),
    );
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: LeadiqAppBar(isScrolled: _isScrolled),
      bottomNavigationBar: LeadiqBottomNavBar(),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [bgColor, Colors.white],
          ),
        ),
        child: SingleChildScrollView(
          controller: _scrollController,
          physics: const BouncingScrollPhysics(),
          child: SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                GreetingHeader(),
                AIInsightCard(),
                MetricsRow(),
                QuickActionsSection(),
                RecentActivitySection(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
