import 'package:flutter/material.dart';

/// Icon for each role. Add one line when a new role appears.
const Map<String, IconData> _roleIcons = {
  'admin': Icons.admin_panel_settings_outlined,
  'operator': Icons.precision_manufacturing_outlined,
  'technicien': Icons.build_outlined,
  'forman': Icons.engineering_outlined,
  'engineer': Icons.architecture_outlined,
  'team_leader': Icons.groups_outlined,
  'department_chief': Icons.account_tree_outlined,
  'manager': Icons.work_outline,
};

/// The icon for [role]. Matches "team_leader", "Team leader" and "team-leader"
/// alike, and falls back to a generic person icon for an unknown role, so a
/// new backend role never breaks the screen.
IconData roleIcon(String role) {
  final key = role.trim().toLowerCase().replaceAll(RegExp(r'[\s-]+'), '_');
  return _roleIcons[key] ?? Icons.person_outline;
}