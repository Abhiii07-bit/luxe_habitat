import 'package:flutter/material.dart';
import '../models/models.dart';
import '../data/mock_data.dart';

class AuthProvider extends ChangeNotifier {
  AppUser? _user;
  bool _isLoading = false;
  String? _error;

  // Stores registered users: email -> {name, password}
  final Map<String, Map<String, String>> _registeredUsers = {};

  AppUser? get user => _user;
  bool get isAuthenticated => _user != null;
  bool get isLoading => _isLoading;
  String? get error => _error;

  void clearError() {
    _error = null;
    notifyListeners();
  }

  Future<bool> signIn(String email, String password) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    await Future.delayed(const Duration(milliseconds: 1500));

    // Check if user is registered
    if (!_registeredUsers.containsKey(email.toLowerCase())) {
      _isLoading = false;
      _error = 'No account found with this email. Please sign up first.';
      notifyListeners();
      return false;
    }

    // Check password
    final stored = _registeredUsers[email.toLowerCase()]!;
    if (stored['password'] != password) {
      _isLoading = false;
      _error = 'Incorrect password. Please try again.';
      notifyListeners();
      return false;
    }

    _user = AppUser(
      id: 'user-${email.hashCode}',
      name: stored['name']!,
      email: email,
      avatarUrl: 'https://i.pravatar.cc/150?img=47',
    );
    _isLoading = false;
    _error = null;
    notifyListeners();
    return true;
  }

  Future<bool> signUp(String name, String email, String password) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    await Future.delayed(const Duration(milliseconds: 1500));

    if (name.isEmpty || email.isEmpty || password.length < 6) {
      _isLoading = false;
      _error = 'Please fill all fields correctly.';
      notifyListeners();
      return false;
    }

    // Check if already registered
    if (_registeredUsers.containsKey(email.toLowerCase())) {
      _isLoading = false;
      _error = 'An account with this email already exists. Please sign in.';
      notifyListeners();
      return false;
    }

    // Register the user
    _registeredUsers[email.toLowerCase()] = {
      'name': name,
      'password': password,
    };

    _user = AppUser(
      id: 'user-${email.hashCode}',
      name: name,
      email: email,
      avatarUrl: 'https://i.pravatar.cc/150?img=47',
    );
    _isLoading = false;
    _error = null;
    notifyListeners();
    return true;
  }

  void signOut() {
    _user = null;
    notifyListeners();
  }
}

class CartProvider extends ChangeNotifier {
  final List<CartItem> _items = [];

  List<CartItem> get items => List.unmodifiable(_items);
  int get itemCount => _items.fold(0, (sum, item) => sum + item.quantity);
  double get totalPrice => _items.fold(0, (sum, item) => sum + item.totalPrice);
  bool get isEmpty => _items.isEmpty;

  double get subtotal => totalPrice;
  double get shipping => totalPrice > 40000 ? 0 : 999;
  double get tax => totalPrice * 0.18;
  double get grandTotal => subtotal + shipping + tax;

  void addItem(Product product, {String? color}) {
    final existingIndex = _items.indexWhere(
      (item) => item.product.id == product.id && item.selectedColor == color,
    );

    if (existingIndex >= 0) {
      _items[existingIndex].quantity++;
    } else {
      _items.add(CartItem(product: product, selectedColor: color));
    }
    notifyListeners();
  }

  void removeItem(String productId) {
    _items.removeWhere((item) => item.product.id == productId);
    notifyListeners();
  }

  void updateQuantity(String productId, int quantity) {
    final index = _items.indexWhere((item) => item.product.id == productId);
    if (index >= 0) {
      if (quantity <= 0) {
        _items.removeAt(index);
      } else {
        _items[index].quantity = quantity;
      }
      notifyListeners();
    }
  }

  void clearCart() {
    _items.clear();
    notifyListeners();
  }

  bool isInCart(String productId) {
    return _items.any((item) => item.product.id == productId);
  }
}

class WishlistProvider extends ChangeNotifier {
  final Set<String> _wishlistIds = {};

  Set<String> get wishlistIds => Set.unmodifiable(_wishlistIds);

  bool isWishlisted(String productId) => _wishlistIds.contains(productId);

  void toggle(String productId) {
    if (_wishlistIds.contains(productId)) {
      _wishlistIds.remove(productId);
    } else {
      _wishlistIds.add(productId);
    }
    notifyListeners();
  }

  List<Product> get wishlistProducts {
    return MockData.products
        .where((p) => _wishlistIds.contains(p.id))
        .toList();
  }
}

class ShopProvider extends ChangeNotifier {
  String _selectedCategory = 'All';
  String _searchQuery = '';
  String _sortBy = 'featured';

  String get selectedCategory => _selectedCategory;
  String get searchQuery => _searchQuery;
  String get sortBy => _sortBy;

  void setCategory(String category) {
    _selectedCategory = category;
    notifyListeners();
  }

  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  void setSortBy(String sort) {
    _sortBy = sort;
    notifyListeners();
  }

  List<Product> get filteredProducts {
    List<Product> result;

    if (_searchQuery.isNotEmpty) {
      result = MockData.search(_searchQuery);
    } else {
      result = MockData.getByCategory(_selectedCategory);
    }

    switch (_sortBy) {
      case 'price_low':
        result.sort((a, b) => a.price.compareTo(b.price));
        break;
      case 'price_high':
        result.sort((a, b) => b.price.compareTo(a.price));
        break;
      case 'rating':
        result.sort((a, b) => b.rating.compareTo(a.rating));
        break;
      case 'newest':
        result = result.where((p) => p.isNew).toList() +
            result.where((p) => !p.isNew).toList();
        break;
      default: // featured
        result = result.where((p) => p.isFeatured).toList() +
            result.where((p) => !p.isFeatured).toList();
    }

    return result;
  }
}
