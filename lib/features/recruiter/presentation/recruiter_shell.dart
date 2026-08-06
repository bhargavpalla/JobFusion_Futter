import 'package:flutter/material.dart';

import '../../auth/auth_dependencies.dart';
import 'dashboard/dashboard_page.dart';

enum RecruiterTab { smartRanking, pipeline }

class RecruiterShell extends StatefulWidget {
  const RecruiterShell({super.key, required this.onSignedOut});

  final VoidCallback onSignedOut;

  @override
  State<RecruiterShell> createState() => _RecruiterShellState();
}

class _RecruiterShellState extends State<RecruiterShell> {
  final _scaffoldKey = GlobalKey<ScaffoldState>();
  RecruiterTab _tab = RecruiterTab.smartRanking;

  String get _title {
    switch (_tab) {
      case RecruiterTab.smartRanking:
        return 'Recruiter dashboard';
      case RecruiterTab.pipeline:
        return 'Pipeline';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      appBar: AppBar(
        title: Text(_title),
        leading: IconButton(
          icon: const Icon(Icons.menu),
          onPressed: () => _scaffoldKey.currentState?.openDrawer(),
        ),
      ),
      drawer: Drawer(
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Padding(
                padding: EdgeInsets.fromLTRB(28, 24, 28, 16),
                child: Text(
                  'Recruiter',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              _DrawerTile(
                label: 'Smart ranking',
                selected: _tab == RecruiterTab.smartRanking,
                onTap: () => _selectTab(RecruiterTab.smartRanking),
              ),
              _DrawerTile(
                label: 'Pipeline',
                selected: _tab == RecruiterTab.pipeline,
                onTap: () => _selectTab(RecruiterTab.pipeline),
              ),
              const Divider(height: 24),
              _DrawerTile(
                label: 'Sign out',
                selected: false,
                onTap: () async {
                  Navigator.pop(context);
                  await AuthDependencies.clearSession();
                  widget.onSignedOut();
                },
              ),
            ],
          ),
        ),
      ),
      body: _buildBody(),
    );
  }

  void _selectTab(RecruiterTab tab) {
    Navigator.pop(context);
    setState(() => _tab = tab);
  }

  Widget _buildBody() {
    switch (_tab) {
      case RecruiterTab.smartRanking:
        return const RecruiterDashboardPage();
      case RecruiterTab.pipeline:
        return const Padding(
          padding: EdgeInsets.all(24),
          child: Text('Pipeline screen coming soon.'),
        );
    }
  }
}

class _DrawerTile extends StatelessWidget {
  const _DrawerTile({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(label),
      selected: selected,
      onTap: onTap,
    );
  }
}
