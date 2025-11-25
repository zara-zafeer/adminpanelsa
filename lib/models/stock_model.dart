class Stock {
  String id; // unique id (could be product id in real app)
  String productName;
  String? attribute; // e.g., "Red", "Size M" (optional)
  int quantity;
  DateTime lastUpdated;

  Stock({
    required this.id,
    required this.productName,
    this.attribute,
    required this.quantity,
    DateTime? lastUpdated,
  }) : lastUpdated = lastUpdated ?? DateTime.now();

  // convenience: update quantity
  void updateQuantity(int newQty) {
    quantity = newQty;
    lastUpdated = DateTime.now();
  }

  // convert to map (useful for Firestore later)
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'productName': productName,
      'attribute': attribute,
      'quantity': quantity,
      'lastUpdated': lastUpdated.toIso8601String(),
    };
  }

  factory Stock.fromMap(Map<String, dynamic> map) => Stock(
    id: map['id'] ?? '',
    productName: map['productName'] ?? '',
    attribute: map['attribute'],
    quantity: (map['quantity'] ?? 0) is int ? map['quantity'] : int.parse(map['quantity'].toString()),
    lastUpdated: map['lastUpdated'] != null ? DateTime.parse(map['lastUpdated']) : DateTime.now(),
  );
}
