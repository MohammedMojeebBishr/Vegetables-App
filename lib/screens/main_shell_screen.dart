import 'package:provider/provider.dart';
import 'package:flutter/material.dart';
import '../state/app_state.dart';
import '../widgets/bottom_nav_bar.dart';
import '../models/models.dart';
import 'home_screen.dart';
import 'categories_screen.dart';
import 'cart_screen.dart';
import 'favorites_screen.dart';
import 'profile_screen.dart';
import 'product_details_screen.dart';

class MainShellScreen extends StatefulWidget {
  const MainShellScreen({super.key});

  @override
  State<MainShellScreen> createState() => _MainShellScreenState();
}

class _MainShellScreenState extends State<MainShellScreen> {
  void _navigateToProductDetails(ProductModel product) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ProductDetailsScreen(product: product),
      ),
    );
  }

  void _navigateToCategoryDetails(CategoryModel category) {
    Navigator.pushNamed(context, '/search');
  }

  @override
  Widget build(BuildContext context) {
    final appState = Provider.of<AppState>(context);

    // Auth Guard Check: if user is not logged in, force return to login screen
    if (!appState.isLoggedIn) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        Navigator.pushReplacementNamed(context, '/login');
      });
    }

    final List<Widget> pages = [
      HomeScreen(onSelectProduct: _navigateToProductDetails),
      CategoriesScreen(onSelectCategory: _navigateToCategoryDetails),
      CartScreen(onProceedToCheckout: () {
        Navigator.pushNamed(context, '/checkout');
      }),
      FavoritesScreen(onSelectProduct: _navigateToProductDetails),
      const ProfileScreen(),
    ];

    return Scaffold(
      body: IndexedStack(
        index: appState.currentBottomNavIndex,
        children: pages,
      ),
      bottomNavigationBar: CustomBottomNavBar(
        currentIndex: appState.currentBottomNavIndex,
        onTap: (index) {
          appState.setBottomNavIndex(index);
        },
      ),
    );
  }
}
