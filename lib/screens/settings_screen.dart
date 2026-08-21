import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../theme/app_theme.dart';
import '../state/app_state.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _notificationsEnabled = true;
  bool _darkModeEnabled = false;

  @override
  Widget build(BuildContext context) {
    final appState = Provider.of<AppState>(context);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_rounded, color: AppColors.textPrimary),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('الإعدادات', style: TextStyle(color: AppColors.textPrimary, fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Container(
            decoration: AppStyles.glassDecoration,
            child: Column(
              children: [
                SwitchListTile(
                  title: const Text('الإشعارات', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
                  value: _notificationsEnabled,
                  activeThumbColor: AppColors.primary,
                  onChanged: (val) {
                    setState(() => _notificationsEnabled = val);
                  },
                ),
                const Divider(height: 1),
                SwitchListTile(
                  title: const Text('الوضع الداكن', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
                  value: _darkModeEnabled,
                  activeThumbColor: AppColors.primary,
                  onChanged: (val) {
                    setState(() => _darkModeEnabled = val);
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Container(
            decoration: AppStyles.glassDecoration,
            child: Column(
              children: [
                ListTile(
                  title: const Text('اللغة', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
                  trailing: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text('العربية', style: TextStyle(color: AppColors.textSecondary, fontSize: 13)),
                      SizedBox(width: 4),
                      Icon(Icons.arrow_forward_ios_rounded, size: 14, color: AppColors.textLight),
                    ],
                  ),
                  onTap: () {},
                ),
                const Divider(height: 1),
                ListTile(
                  title: const Text('العملة', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
                  trailing: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text('ر.س - ريال سعودي', style: TextStyle(color: AppColors.textSecondary, fontSize: 13)),
                      SizedBox(width: 4),
                      Icon(Icons.arrow_forward_ios_rounded, size: 14, color: AppColors.textLight),
                    ],
                  ),
                  onTap: () {},
                ),
                const Divider(height: 1),
                ListTile(
                  title: const Text('الموقع', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
                  trailing: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text('الرياض، المملكة العربية السعودية', style: TextStyle(color: AppColors.textSecondary, fontSize: 13)),
                      SizedBox(width: 4),
                      Icon(Icons.arrow_forward_ios_rounded, size: 14, color: AppColors.textLight),
                    ],
                  ),
                  onTap: () {},
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Container(
            decoration: AppStyles.glassDecoration,
            child: ListTile(
              title: const Text('عن التطبيق', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
              trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 14, color: AppColors.textLight),
              onTap: () {},
            ),
          ),
          const SizedBox(height: 24),
          TextButton(
            onPressed: () {
              appState.logout();
              Navigator.pushNamedAndRemoveUntil(context, '/login', (route) => false);
            },
            child: const Text(
              'تسجيل الخروج',
              style: TextStyle(color: AppColors.badgeRed, fontWeight: FontWeight.bold, fontSize: 16),
            ),
          ),
        ],
      ),
    );
  }
}
