class CartItemModel {
  final String id;
  final String productId;
  final String productName;
  final String productImage;
  final double price;
  final int quantity;
  final String? selectedSize;
  final String? selectedColor;
  final double? originalPrice;
  final double? discountPercentage;

  const CartItemModel({
    required this.id,
    required this.productId,
    required this.productName,
    required this.productImage,
    required this.price,
    required this.quantity,
    this.selectedSize,
    this.selectedColor,
    this.originalPrice,
    this.discountPercentage,
  });

  // Create from JSON
  factory CartItemModel.fromJson(Map<String, dynamic> json) {
    return CartItemModel(
      id: json['id'] ?? '',
      productId: json['productId'] ?? '',
      productName: json['productName'] ?? '',
      productImage: json['productImage'] ?? '',
      price: (json['price'] ?? 0.0).toDouble(),
      quantity: json['quantity'] ?? 0,
      selectedSize: json['selectedSize'],
      selectedColor: json['selectedColor'],
      originalPrice: json['originalPrice'] != null ? (json['originalPrice'] as num).toDouble() : null,
      discountPercentage: json['discountPercentage'] != null ? (json['discountPercentage'] as num).toDouble() : null,
    );
  }

  // Convert to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'productId': productId,
      'productName': productName,
      'productImage': productImage,
      'price': price,
      'quantity': quantity,
      'selectedSize': selectedSize,
      'selectedColor': selectedColor,
      'originalPrice': originalPrice,
      'discountPercentage': discountPercentage,
    };
  }

  // Copy with method
  CartItemModel copyWith({
    String? id,
    String? productId,
    String? productName,
    String? productImage,
    double? price,
    int? quantity,
    String? selectedSize,
    String? selectedColor,
    double? originalPrice,
    double? discountPercentage,
  }) {
    return CartItemModel(
      id: id ?? this.id,
      productId: productId ?? this.productId,
      productName: productName ?? this.productName,
      productImage: productImage ?? this.productImage,
      price: price ?? this.price,
      quantity: quantity ?? this.quantity,
      selectedSize: selectedSize ?? this.selectedSize,
      selectedColor: selectedColor ?? this.selectedColor,
      originalPrice: originalPrice ?? this.originalPrice,
      discountPercentage: discountPercentage ?? this.discountPercentage,
    );
  }

  // Get total price for this item
  double get totalPrice => price * quantity;

  // Get discounted price if available
  double get discountedPrice {
    if (originalPrice != null && discountPercentage != null) {
      return originalPrice! * (1 - discountPercentage! / 100);
    }
    return price;
  }

  // Get savings amount
  double get savings {
    if (originalPrice != null) {
      return originalPrice! - price;
    }
    return 0.0;
  }

  // Check if item has discount
  bool get hasDiscount => originalPrice != null && originalPrice! > price;
} 