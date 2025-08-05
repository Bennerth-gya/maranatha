import 'package:get/get.dart';
import 'package:maranatha/features/shop/models/cart_item_model.dart';

class CartController extends GetxController {
  static CartController get instance => Get.find();

  final RxList<CartItemModel> cartItems = <CartItemModel>[].obs;
  final RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    loadCartItems();
  }

  void loadCartItems() {
    // TODO: Load cart items from local storage or API
    // For now, adding some sample items
    cartItems.value = [
      const CartItemModel(
        id: '1',
        productId: 'prod_1',
        productName: 'Nike Air Max 270',
        productImage: 'assets/images/products/nike_air_max.jpg',
        price: 129.99,
        quantity: 2,
        selectedSize: '42',
        selectedColor: 'Black',
        originalPrice: 159.99,
        discountPercentage: 18.75,
      ),
      const CartItemModel(
        id: '2',
        productId: 'prod_2',
        productName: 'Adidas Ultraboost 21',
        productImage: 'assets/images/products/adidas_ultraboost.jpg',
        price: 179.99,
        quantity: 1,
        selectedSize: '41',
        selectedColor: 'White',
      ),
    ];
  }

  // Add item to cart
  void addToCart(CartItemModel item) {
    final existingItemIndex = cartItems.indexWhere((cartItem) => 
      cartItem.productId == item.productId && 
      cartItem.selectedSize == item.selectedSize && 
      cartItem.selectedColor == item.selectedColor
    );

    if (existingItemIndex != -1) {
      // Update quantity of existing item
      final existingItem = cartItems[existingItemIndex];
      cartItems[existingItemIndex] = existingItem.copyWith(
        quantity: existingItem.quantity + item.quantity,
      );
    } else {
      // Add new item
      cartItems.add(item);
    }
    
    // TODO: Save to local storage or API
    Get.snackbar(
      'Success',
      'Item added to cart',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  // Remove item from cart
  void removeFromCart(String itemId) {
    cartItems.removeWhere((item) => item.id == itemId);
    // TODO: Save to local storage or API
  }

  // Update item quantity
  void updateQuantity(String itemId, int newQuantity) {
    if (newQuantity <= 0) {
      removeFromCart(itemId);
      return;
    }

    final index = cartItems.indexWhere((item) => item.id == itemId);
    if (index != -1) {
      cartItems[index] = cartItems[index].copyWith(quantity: newQuantity);
      // TODO: Save to local storage or API
    }
  }

  // Increase quantity
  void increaseQuantity(String itemId) {
    final index = cartItems.indexWhere((item) => item.id == itemId);
    if (index != -1) {
      final currentQuantity = cartItems[index].quantity;
      updateQuantity(itemId, currentQuantity + 1);
    }
  }

  // Decrease quantity
  void decreaseQuantity(String itemId) {
    final index = cartItems.indexWhere((item) => item.id == itemId);
    if (index != -1) {
      final currentQuantity = cartItems[index].quantity;
      updateQuantity(itemId, currentQuantity - 1);
    }
  }

  // Clear cart
  void clearCart() {
    cartItems.clear();
    // TODO: Save to local storage or API
  }

  // Get cart item count
  int get cartItemCount {
    return cartItems.fold(0, (sum, item) => sum + item.quantity);
  }

  // Get subtotal (before tax and shipping)
  double get subtotal {
    return cartItems.fold(0.0, (sum, item) => sum + item.totalPrice);
  }

  // Get total savings from discounts
  double get totalSavings {
    return cartItems.fold(0.0, (sum, item) => sum + item.savings);
  }

  // Get tax amount (assuming 8.5% tax rate)
  double get taxAmount {
    return subtotal * 0.085;
  }

  // Get shipping cost (free shipping over $50, otherwise $5.99)
  double get shippingCost {
    return subtotal >= 50.0 ? 0.0 : 5.99;
  }

  // Get total amount
  double get totalAmount {
    return subtotal + taxAmount + shippingCost;
  }

  // Check if cart is empty
  bool get isCartEmpty => cartItems.isEmpty;

  // Check if eligible for free shipping
  bool get isEligibleForFreeShipping => subtotal >= 50.0;

  // Get items with discount
  List<CartItemModel> get discountedItems {
    return cartItems.where((item) => item.hasDiscount).toList();
  }

  // Get unique product count
  int get uniqueProductCount => cartItems.length;

  // Check if item exists in cart
  bool isItemInCart(String productId, {String? size, String? color}) {
    return cartItems.any((item) => 
      item.productId == productId && 
      (size == null || item.selectedSize == size) &&
      (color == null || item.selectedColor == color)
    );
  }

  // Get item quantity in cart
  int getItemQuantity(String productId, {String? size, String? color}) {
    final item = cartItems.firstWhereOrNull((item) => 
      item.productId == productId && 
      (size == null || item.selectedSize == size) &&
      (color == null || item.selectedColor == color)
    );
    return item?.quantity ?? 0;
  }
} 