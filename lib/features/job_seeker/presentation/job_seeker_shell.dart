import 'package:flutter/material.dart';

import '../../auth/auth_dependencies.dart';
import 'dashboard/dashboard_page.dart';
import 'preferences/preferences_page.dart';

enum JobSeekerTab { dashboard, preferences, savedJobs }

class JobSeekerShell extends StatefulWidget {
  const JobSeekerShell({super.key, required this.onSignedOut});

  final VoidCallback onSignedOut;

  @override
  State<JobSeekerShell> createState() => _JobSeekerShellState();
}

class _JobSeekerShellState extends State<JobSeekerShell> {
  final _scaffoldKey = GlobalKey<ScaffoldState>();
  JobSeekerTab _tab = JobSeekerTab.dashboard;

  String get _title {
    switch (_tab) {
      case JobSeekerTab.dashboard:
        return 'Dashboard';
      case JobSeekerTab.preferences:
        return 'Job preferences';
      case JobSeekerTab.savedJobs:
        return 'Saved jobs';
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
                  'Job seeker',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              _DrawerTile(
                label: 'Dashboard',
                selected: _tab == JobSeekerTab.dashboard,
                onTap: () => _selectTab(JobSeekerTab.dashboard),
              ),
              _DrawerTile(
                label: 'Job preferences',
                selected: _tab == JobSeekerTab.preferences,
                onTap: () => _selectTab(JobSeekerTab.preferences),
              ),
              _DrawerTile(
                label: 'Saved jobs',
                selected: _tab == JobSeekerTab.savedJobs,
                onTap: () => _selectTab(JobSeekerTab.savedJobs),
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

  void _selectTab(JobSeekerTab tab) {
    Navigator.pop(context);
    setState(() => _tab = tab);
  }

  Widget _buildBody() {
    switch (_tab) {
      case JobSeekerTab.dashboard:
        return const DashboardPage();
      case JobSeekerTab.preferences:
        return const PreferencesPage();
      case JobSeekerTab.savedJobs:
        return const Padding(
          padding: EdgeInsets.all(24),
          child: Text('Saved jobs will appear here.'),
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
