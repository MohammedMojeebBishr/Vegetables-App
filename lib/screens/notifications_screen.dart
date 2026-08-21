import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final notifications = [
      {
        'title': 'خصم 20% على الفواكه اليوم!',
        'desc': 'لا تفوت العرض المميز على التفاح والموز.',
        'time': 'الآن',
        'icon': Icons.local_offer_outlined,
        'color': Colors.orange,
      },
      {
        'title': 'وصلت فواكه موسمية جديدة',
        'desc': 'تسوق الآن طازج أول بأول.',
        'time': '10:30 ص',
        'icon': Icons.eco_outlined,
        'color': AppColors.primary,
      },
      {
        'title': 'لديك منتجات في سلتك',
        'desc': 'أكمل طلبك قبل نفاد الكميات.',
        'time': 'أمس',
        'icon': Icons.shopping_bag_outlined,
        'color': Colors.blue,
      },
      {
        'title': 'توصيل مجاني اليوم',
        'desc': 'للطلبات فوق 100 ريال.',
        'time': 'أمس',
        'icon': Icons.card_giftcard_outlined,
        'color': Colors.purple,
      },
    ];

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_rounded, color: AppColors.textPrimary),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'الإشعارات',
          style: TextStyle(color: AppColors.textPrimary, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: notifications.length,
        separatorBuilder: (context, index) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          final item = notifications[index];
          return Container(
            padding: const EdgeInsets.all(16),
            decoration: AppStyles.glassDecoration,
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: (item['color'] as Color).withValues(alpha: 0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(item['icon'] as IconData, color: item['color'] as Color),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item['title'] as String,
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        item['desc'] as String,
                        style: const TextStyle(fontSize: 12, color: AppColors.textSecondary),
                      ),
                    ],
                  ),
                ),
                Text(
                  item['time'] as String,
                  style: const TextStyle(fontSize: 11, color: AppColors.textLight),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
