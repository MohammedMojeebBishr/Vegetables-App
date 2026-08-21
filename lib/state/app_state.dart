import 'package:flutter/material.dart';
import '../models/models.dart';
import '../data/mock_data.dart';

class AppState extends ChangeNotifier {
  bool _isLoggedIn = false;
  String _userName = 'أحمد محمد';
  String _userEmail = 'ahmed@example.com';
  String _userPhone = '0500000000';
  final String _userAddress = 'الرياض - حي النخيل - شارع الأمير محمد بن سلمان';

  final List<CartItemModel> _cartItems = [
    CartItemModel(product: MockData.products[0], quantity: 1, selectedWeight: '1 كيلو'),
    CartItemModel(product: MockData.products[1], quantity: 1, selectedWeight: '1 كيلو'),
    CartItemModel(product: MockData.products[2], quantity: 1, selectedWeight: '1 كيلو'),
  ];

  final List<ProductModel> _allProducts = List.from(MockData.products);
  int _currentBottomNavIndex = 0;

  // Getters
  bool get isLoggedIn => _isLoggedIn;
  String get userName => _userName;
  String get userEmail => _userEmail;
  String get userPhone => _userPhone;
  String get userAddress => _userAddress;
  List<CartItemModel> get cartItems => _cartItems;
  List<ProductModel> get allProducts => _allProducts;
  List<ProductModel> get favoriteProducts => _allProducts.where((p) => p.isFavorite).toList();
  int get currentBottomNavIndex => _currentBottomNavIndex;

  double get subtotal => _cartItems.fold(0, (sum, item) => sum + item.totalPrice);
  double get deliveryFee => _cartItems.isEmpty ? 0.0 : 5.0;
  double get discount => 1.5;
  double get total => subtotal + deliveryFee - discount;

  // Auth Methods
  void login(String email, String password) {
    _isLoggedIn = true;
    _userEmail = email.isNotEmpty ? email : 'ahmed@example.com';
    notifyListeners();
  }

  void register({required String name, required String phone, required String email, required String password}) {
    _userName = name;
    _userPhone = phone;
    _userEmail = email;
    _isLoggedIn = true;
    notifyListeners();
  }

  void logout() {
    _isLoggedIn = false;
    _currentBottomNavIndex = 0;
    notifyListeners();
  }

  void setBottomNavIndex(int index) {
    _currentBottomNavIndex = index;
    notifyListeners();
  }

  // Cart Methods
  void addToCart(ProductModel product, {int quantity = 1, String weight = '1 كيلو'}) {
    final index = _cartItems.indexWhere((item) => item.product.id == product.id);
    if (index >= 0) {
      _cartItems[index].quantity += quantity;
    } else {
      _cartItems.add(CartItemModel(product: product, quantity: quantity, selectedWeight: weight));
    }
    notifyListeners();
  }

  void updateQuantity(String productId, int delta) {
    final index = _cartItems.indexWhere((item) => item.product.id == productId);
    if (index >= 0) {
      _cartItems[index].quantity += delta;
      if (_cartItems[index].quantity <= 0) {
        _cartItems.removeAt(index);
      }
      notifyListeners();
    }
  }

  void removeFromCart(String productId) {
    _cartItems.removeWhere((item) => item.product.id == productId);
    notifyListeners();
  }

  void clearCart() {
    _cartItems.clear();
    notifyListeners();
  }

  // Favorites
  void toggleFavorite(String productId) {
    final index = _allProducts.indexWhere((p) => p.id == productId);
    if (index >= 0) {
      _allProducts[index].isFavorite = !_allProducts[index].isFavorite;
      notifyListeners();
    }
  }
}
