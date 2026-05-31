import 'package:flutter/material.dart';
import '../models/app_env.dart';
import '../models/product.dart';
import '../models/cart_item.dart';
import '../services/product_service.dart';

class StoreProvider with ChangeNotifier {
  final ProductService _productService = ProductService();

  final AppEnvironment _environment;
  List<Product> _products = [];
  List<Product> _filteredProducts = [];
  final List<CartItem> _cart = [];
  String _searchQuery = '';
  bool _isLoading = false;

  StoreProvider({AppEnvironment? environment})
      : _environment = environment ?? AppEnvironment.current {
    fetchProducts();
  }

  // Getters
  AppEnvironment get environment => _environment;
  List<Product> get products => _filteredProducts;
  List<CartItem> get cart => _cart;
  String get searchQuery => _searchQuery;
  bool get isLoading => _isLoading;

  int get cartItemCount {
    if (_environment == AppEnvironment.demo) return 0;
    return _cart.fold(0, (sum, item) => sum + item.quantity);
  }

  double get cartTotal {
    if (_environment == AppEnvironment.demo) return 0.0;
    return _cart.fold(0.0, (sum, item) => sum + item.totalPrice);
  }

  // Fetch Products
  Future<void> fetchProducts() async {
    _isLoading = true;
    notifyListeners();

    try {
      _products = await _productService.fetchProducts(_environment);
      _filterProducts();
    } catch (e) {
      _products = [];
      _filteredProducts = [];
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Search
  void setSearchQuery(String query) {
    _searchQuery = query;
    _filterProducts();
    notifyListeners();
  }

  void _filterProducts() {
    if (_searchQuery.isEmpty) {
      _filteredProducts = List.from(_products);
    } else {
      _filteredProducts = _products
          .where((product) =>
              product.name.toLowerCase().contains(_searchQuery.toLowerCase()))
          .toList();
    }
  }

  // Cart Operations
  void addToCart(Product product) {
    if (_environment == AppEnvironment.demo) return; // Prevent adding to cart in Demo mode

    final existingIndex = _cart.indexWhere((item) => item.product.id == product.id);
    if (existingIndex >= 0) {
      _cart[existingIndex].quantity += 1;
    } else {
      _cart.add(CartItem(product: product));
    }
    notifyListeners();
  }

  void increaseQuantity(Product product) {
    if (_environment == AppEnvironment.demo) return;

    final index = _cart.indexWhere((item) => item.product.id == product.id);
    if (index >= 0) {
      _cart[index].quantity += 1;
      notifyListeners();
    }
  }

  void decreaseQuantity(Product product) {
    if (_environment == AppEnvironment.demo) return;

    final index = _cart.indexWhere((item) => item.product.id == product.id);
    if (index >= 0) {
      if (_cart[index].quantity > 1) {
        _cart[index].quantity -= 1;
      } else {
        _cart.removeAt(index);
      }
      notifyListeners();
    }
  }

  void removeFromCart(Product product) {
    _cart.removeWhere((item) => item.product.id == product.id);
    notifyListeners();
  }

  void clearCart() {
    _cart.clear();
    notifyListeners();
  }
}
