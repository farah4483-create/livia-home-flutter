import 'package:flutter/material.dart';
import '../models/product_model.dart';
import '../services/api_service.dart';

class ProductProvider extends ChangeNotifier {
  final ApiService _apiService = ApiService();

  List<Product> _products = [];
  Product? _selectedProduct;

  bool _isLoading = false;
  bool _isDetailsLoading = false;

  String? _error;
  String? _detailsError;

  String _selectedCategory = 'All';
  String _searchQuery = '';

  List<Product> get products => _products;
  Product? get selectedProduct => _selectedProduct;

  bool get isLoading => _isLoading;
  bool get isDetailsLoading => _isDetailsLoading;

  String? get error => _error;
  String? get detailsError => _detailsError;

  String get selectedCategory => _selectedCategory;
  String get searchQuery => _searchQuery;

  List<Product> get filteredProducts {
    return _products.where((product) {
      final matchesCategory =
          _selectedCategory == 'All' ||
              product.category == _selectedCategory;

      final matchesSearch = product.title
          .toLowerCase()
          .contains(_searchQuery.toLowerCase());

      return matchesCategory && matchesSearch;
    }).toList();
  }

  Future<void> fetchProducts() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final allProducts =
      await _apiService.fetchProducts();

      _products = allProducts.where((product) {
        return [
          'home-decoration',
          'kitchen-accessories',
          'furniture',
        ].contains(product.category);
      }).toList();
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> fetchProductDetails(int id) async {
    _isDetailsLoading = true;
    _detailsError = null;
    _selectedProduct = null;
    notifyListeners();

    try {
      _selectedProduct =
      await _apiService.fetchProductById(id);
    } catch (e) {
      _detailsError = e.toString();
    } finally {
      _isDetailsLoading = false;
      notifyListeners();
    }
  }

  void setCategory(String category) {
    _selectedCategory = category;
    notifyListeners();
  }

  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }
}