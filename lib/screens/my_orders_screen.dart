import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class MyOrdersScreen extends StatelessWidget {
  const MyOrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor: AppColors.background,
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_ios_rounded, color: AppColors.textPrimary),
            onPressed: () => Navigator.pop(context),
          ),
          title: const Text('طلباتي', style: TextStyle(color: AppColors.textPrimary, fontWeight: FontWeight.bold)),
          centerTitle: true,
          bottom: const TabBar(
            labelColor: AppColors.primary,
            unselectedLabelColor: AppColors.textSecondary,
            indicatorColor: AppColors.primary,
            tabs: [
              Tab(text: 'الكل'),
              Tab(text: 'قيد التجهيز'),
              Tab(text: 'تم التسليم'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _buildOrderList(context),
            _buildOrderList(context, statusFilter: 'قيد التجهيز'),
            _buildOrderList(context, statusFilter: 'تم التسليم'),
          ],
        ),
      ),
    );
  }

  Widget _buildOrderList(BuildContext context, {String? statusFilter}) {
    final orders = [
      {'id': '#123456', 'date': '20 مايو 2024', 'price': '18.0 ر.س', 'status': 'قيد التجهيز', 'image': 'https://dummyimage.com/600x400/eeeeee/2E7D32.png&text=Add+Real+Link+Here'},
      {'id': '#123455', 'date': '10 مايو 2024', 'price': '45.0 ر.س', 'status': 'تم التسليم', 'image': 'https://dummyimage.com/600x400/eeeeee/2E7D32.png&text=Add+Real+Link+Here'},
      {'id': '#123454', 'date': '01 مايو 2024', 'price': '32.5 ر.س', 'status': 'تم التسليم', 'image': 'https://dummyimage.com/600x400/eeeeee/2E7D32.png&text=Add+Real+Link+Here'},
    ];

    final filtered = statusFilter == null ? orders : orders.where((o) => o['status'] == statusFilter).toList();

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: filtered.length,
      itemBuilder: (context, index) {
        final order = filtered[index];
        return GestureDetector(
          onTap: () {
            Navigator.pushNamed(context, '/order_tracking');
          },
          child: Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(12),
            decoration: AppStyles.glassDecoration,
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.network(
                    order['image']!,
                    width: 70,
                    height: 70,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(order['id']!, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                          Text(
                            order['status']!,
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                              color: order['status'] == 'قيد التجهيز' ? Colors.orange : AppColors.primary,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(order['date']!, style: const TextStyle(fontSize: 12, color: AppColors.textSecondary)),
                      const SizedBox(height: 6),
                      Text(order['price']!, style: const TextStyle(fontWeight: FontWeight.bold, color: AppColors.priceGreen)),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
