import 'package:provider/provider.dart';
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../state/app_state.dart';

class CheckoutFlowScreen extends StatefulWidget {
  const CheckoutFlowScreen({super.key});

  @override
  State<CheckoutFlowScreen> createState() => _CheckoutFlowScreenState();
}

class _CheckoutFlowScreenState extends State<CheckoutFlowScreen> {
  int _currentStep = 0; // 0: User info, 1: Address, 2: Delivery time, 3: Payment method, 4: Review, 5: Success

  String _selectedPaymentMethod = 'cash'; // 'cash', 'card', 'wallet'
  String _selectedTimeSlot = 'today_4_7';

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
          onPressed: () {
            if (_currentStep > 0 && _currentStep < 5) {
              setState(() => _currentStep--);
            } else {
              Navigator.pop(context);
            }
          },
        ),
        title: Text(
          _getStepTitle(),
          style: const TextStyle(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Column(
          children: [
            if (_currentStep < 5) _buildStepIndicator(),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: _buildStepContent(appState),
              ),
            ),
            if (_currentStep < 5) _buildBottomButton(),
          ],
        ),
      ),
    );
  }

  String _getStepTitle() {
    switch (_currentStep) {
      case 0:
        return 'إتمام الطلب - البيانات';
      case 1:
        return 'إتمام الطلب - العنوان';
      case 2:
        return 'إتمام الطلب - وقت التوصيل';
      case 3:
        return 'إتمام الطلب - طريقة الدفع';
      case 4:
        return 'إتمام الطلب - مراجعة الطلب';
      case 5:
        return 'تم تأكيد طلبك';
      default:
        return 'إتمام الطلب';
    }
  }

  Widget _buildStepIndicator() {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: List.generate(5, (index) {
          final isCompleted = index < _currentStep;
          final isCurrent = index == _currentStep;
          return Container(
            margin: const EdgeInsets.symmetric(horizontal: 4),
            width: isCurrent ? 24 : 10,
            height: 8,
            decoration: BoxDecoration(
              color: isCurrent
                  ? AppColors.primary
                  : (isCompleted ? AppColors.primary.withValues(alpha: 0.5) : Colors.grey[300]),
              borderRadius: BorderRadius.circular(4),
            ),
          );
        }),
      ),
    );
  }

  Widget _buildStepContent(AppState appState) {
    switch (_currentStep) {
      case 0:
        return _buildUserInfoStep(appState);
      case 1:
        return _buildAddressStep(appState);
      case 2:
        return _buildDeliveryTimeStep();
      case 3:
        return _buildPaymentMethodStep();
      case 4:
        return _buildOrderReviewStep(appState);
      case 5:
        return _buildSuccessStep();
      default:
        return Container();
    }
  }

  // Step 0: User Info (Frame 8)
  Widget _buildUserInfoStep(AppState appState) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('بيانات العميل', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        const SizedBox(height: 16),
        _buildTextField('الاسم الكامل', appState.userName),
        const SizedBox(height: 16),
        _buildTextField('رقم الجوال', appState.userPhone),
        const SizedBox(height: 16),
        _buildTextField('البريد الإلكتروني', appState.userEmail),
      ],
    );
  }

  // Step 1: Address (Frame 9)
  Widget _buildAddressStep(AppState appState) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('عنوان التوصيل', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        const SizedBox(height: 16),
        Container(
          height: 180,
          width: double.infinity,
          decoration: BoxDecoration(
            color: Colors.grey[200],
            borderRadius: BorderRadius.circular(16),
            image: const DecorationImage(
              image: NetworkImage('https://dummyimage.com/600x400/eeeeee/2E7D32.png&text=Add+Real+Link+Here'),
              fit: BoxFit.cover,
            ),
          ),
          child: const Center(
            child: Icon(Icons.location_on_rounded, size: 40, color: AppColors.primary),
          ),
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: AppStyles.glassDecoration,
          child: Row(
            children: [
              const Icon(Icons.radio_button_checked, color: AppColors.primary),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('المنزل', style: TextStyle(fontWeight: FontWeight.bold)),
                    const SizedBox(height: 4),
                    Text(appState.userAddress, style: const TextStyle(fontSize: 12, color: AppColors.textSecondary)),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        OutlinedButton.icon(
          onPressed: () {},
          icon: const Icon(Icons.add, color: AppColors.primary),
          label: const Text('إضافة عنوان جديد', style: TextStyle(color: AppColors.primary)),
          style: OutlinedButton.styleFrom(
            side: const BorderSide(color: AppColors.primary),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          ),
        ),
      ],
    );
  }

  // Step 2: Delivery Time (Frame 10)
  Widget _buildDeliveryTimeStep() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('اختر الوقت المناسب لك', style: TextStyle(fontSize: 14, color: AppColors.textSecondary)),
        const SizedBox(height: 16),
        _buildTimeOption('اليوم', 'من 1:00 م - 4:00 م', 'today_1_4'),
        _buildTimeOption('اليوم', 'من 4:00 م - 7:00 م', 'today_4_7'),
        _buildTimeOption('غداً', 'من 10:00 ص - 1:00 م', 'tomorrow_10_1'),
        _buildTimeOption('غداً', 'من 4:00 م - 7:00 م', 'tomorrow_4_7'),
      ],
    );
  }

  Widget _buildTimeOption(String day, String time, String slotKey) {
    final isSelected = _selectedTimeSlot == slotKey;
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedTimeSlot = slotKey;
        });
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? AppColors.primary : Colors.grey[200]!,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            Icon(
              isSelected ? Icons.check_circle_rounded : Icons.radio_button_unchecked,
              color: isSelected ? AppColors.primary : AppColors.textLight,
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(day, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                const SizedBox(height: 2),
                Text(time, style: const TextStyle(fontSize: 12, color: AppColors.textSecondary)),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // Step 3: Payment Method (Frame 11)
  Widget _buildPaymentMethodStep() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('طريقة الدفع', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        const SizedBox(height: 16),
        _buildPaymentOption('الدفع عند الاستلام', Icons.money_rounded, 'cash'),
        _buildPaymentOption('بطاقة بنكية (Visa / Mada)', Icons.credit_card_rounded, 'card'),
        _buildPaymentOption('محفظة إلكترونية (Apple Pay / STC)', Icons.account_balance_wallet_rounded, 'wallet'),
      ],
    );
  }

  Widget _buildPaymentOption(String title, IconData icon, String methodKey) {
    final isSelected = _selectedPaymentMethod == methodKey;
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedPaymentMethod = methodKey;
        });
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? AppColors.primary : Colors.grey[200]!,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            Icon(
              isSelected ? Icons.check_circle_rounded : Icons.radio_button_unchecked,
              color: isSelected ? AppColors.primary : AppColors.textLight,
            ),
            const SizedBox(width: 12),
            Icon(icon, color: AppColors.primary),
            const SizedBox(width: 12),
            Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
          ],
        ),
      ),
    );
  }

  // Step 4: Order Review (Frame 12)
  Widget _buildOrderReviewStep(AppState appState) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('مراجعة الطلب', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        const SizedBox(height: 16),
        ...appState.cartItems.map((item) => Padding(
              padding: const EdgeInsets.symmetric(vertical: 4.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('${item.product.name} (x${item.quantity})', style: const TextStyle(fontSize: 14)),
                  Text('${item.totalPrice.toStringAsFixed(1)} ر.س', style: const TextStyle(fontWeight: FontWeight.bold)),
                ],
              ),
            )),
        const Divider(height: 24),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text('الإجمالي'),
            Text('${appState.subtotal.toStringAsFixed(1)} ر.س', style: const TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
        const SizedBox(height: 4),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text('تكلفة التوصيل'),
            Text('${appState.deliveryFee.toStringAsFixed(1)} ر.س', style: const TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
        const SizedBox(height: 4),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text('الخصم'),
            Text('- ${appState.discount.toStringAsFixed(1)} ر.س', style: const TextStyle(color: AppColors.badgeRed, fontWeight: FontWeight.bold)),
          ],
        ),
        const Divider(height: 24),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text('الإجمالي النهائي', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            Text('${appState.total.toStringAsFixed(1)} ر.س', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.priceGreen)),
          ],
        ),
      ],
    );
  }

  // Step 5: Success Screen (Frame 13)
  Widget _buildSuccessStep() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const SizedBox(height: 40),
        Container(
          padding: const EdgeInsets.all(20),
          decoration: const BoxDecoration(
            color: AppColors.primaryLight,
            shape: BoxShape.circle,
          ),
          child: const Icon(Icons.check_circle_rounded, size: 80, color: AppColors.primary),
        ),
        const SizedBox(height: 24),
        const Text(
          'تم تأكيد طلبك بنجاح!',
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
        ),
        const SizedBox(height: 8),
        const Text(
          'رقم الطلب',
          style: TextStyle(color: AppColors.textSecondary, fontSize: 13),
        ),
        const Text(
          '#123456',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.primary),
        ),
        const SizedBox(height: 12),
        const Text(
          'سيتم توصيل طلبك في\nاليوم من 4:00 م - 7:00 م',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 14, color: AppColors.textSecondary, height: 1.4),
        ),
        const SizedBox(height: 40),
        SizedBox(
          width: double.infinity,
          height: 52,
          child: ElevatedButton(
            onPressed: () {
              Navigator.pushNamed(context, '/order_tracking');
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            child: const Text('تتبع الطلب', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
          ),
        ),
        const SizedBox(height: 12),
        OutlinedButton(
          onPressed: () {
            Navigator.pushReplacementNamed(context, '/main');
          },
          style: OutlinedButton.styleFrom(
            side: const BorderSide(color: AppColors.primary),
            minimumSize: const Size(double.infinity, 52),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          ),
          child: const Text('العودة للرئيسية', style: TextStyle(color: AppColors.primary, fontSize: 16, fontWeight: FontWeight.bold)),
        ),
      ],
    );
  }

  Widget _buildTextField(String label, String value) {
    return TextField(
      controller: TextEditingController(text: value),
      textAlign: TextAlign.right,
      decoration: InputDecoration(
        labelText: label,
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }

  Widget _buildBottomButton() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: const BoxDecoration(
        color: Colors.white,
        boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 10, offset: Offset(0, -4))],
      ),
      child: SizedBox(
        width: double.infinity,
        height: 52,
        child: ElevatedButton(
          onPressed: () {
            setState(() {
              if (_currentStep < 5) {
                _currentStep++;
              }
            });
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primary,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          ),
          child: Text(
            _currentStep == 4 ? 'تأكيد الطلب' : 'التالي',
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
          ),
        ),
      ),
    );
  }
}
