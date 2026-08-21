import 'package:provider/provider.dart';
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../state/app_state.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final appState = Provider.of<AppState>(context);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          'الحساب الشخصي',
          style: TextStyle(color: AppColors.textPrimary, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // User Header Info (Frame 19)
            Center(
              child: Column(
                children: [
                  const CircleAvatar(
                    radius: 40,
                    backgroundImage: NetworkImage('https://dummyimage.com/600x400/eeeeee/2E7D32.png&text=Add+Real+Link+Here'),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    appState.userName,
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    appState.userEmail,
                    style: const TextStyle(fontSize: 13, color: AppColors.textSecondary),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Profile Menu List
            _buildMenuItem(Icons.shopping_bag_outlined, 'طلباتي', () {
              Navigator.pushNamed(context, '/orders');
            }),
            _buildMenuItem(Icons.location_on_outlined, 'العناوين', () {}),
            _buildMenuItem(Icons.payment_outlined, 'طرق الدفع', () {}),
            _buildMenuItem(Icons.confirmation_number_outlined, 'الكوبونات', () {}),
            _buildMenuItem(Icons.favorite_border_rounded, 'المفضلة', () {
              appState.setBottomNavIndex(3);
            }),
            _buildMenuItem(Icons.notifications_none_rounded, 'الإشعارات', () {
              Navigator.pushNamed(context, '/notifications');
            }),
            _buildMenuItem(Icons.help_outline_rounded, 'المساعدة والأسئلة الشائعة', () {
              Navigator.pushNamed(context, '/help');
            }),
            _buildMenuItem(Icons.settings_outlined, 'الإعدادات', () {
              Navigator.pushNamed(context, '/settings');
            }),
            const SizedBox(height: 16),
            // Logout Button
            TextButton.icon(
              onPressed: () {
                appState.logout();
                Navigator.pushNamedAndRemoveUntil(context, '/login', (route) => false);
              },
              icon: const Icon(Icons.logout_rounded, color: AppColors.badgeRed),
              label: const Text(
                'تسجيل الخروج',
                style: TextStyle(color: AppColors.badgeRed, fontWeight: FontWeight.bold, fontSize: 16),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuItem(IconData icon, String title, VoidCallback onTap) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: AppStyles.glassDecoration,
      child: ListTile(
        onTap: onTap,
        leading: Icon(icon, color: AppColors.primary),
        title: Text(title, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
        trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 14, color: AppColors.textLight),
      ),
    );
  }
}
