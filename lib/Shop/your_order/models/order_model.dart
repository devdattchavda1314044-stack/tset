/// Product item representation within an order.
class OrderProductItem {
  final String id;
  final String name;
  final String thumbnailAsset;
  final int quantity;
  final String? price;

  const OrderProductItem({
    required this.id,
    required this.name,
    required this.thumbnailAsset,
    this.quantity = 1,
    this.price,
  });

  Map<String, dynamic> toJson() => <String, dynamic>{
        'id': id,
        'name': name,
        'thumbnailAsset': thumbnailAsset,
        'quantity': quantity,
        'price': price,
      };

  factory OrderProductItem.fromJson(Map<String, dynamic> json) =>
      OrderProductItem(
        id: json['id'] as String,
        name: json['name'] as String,
        thumbnailAsset: json['thumbnailAsset'] as String,
        quantity: json['quantity'] as int? ?? 1,
        price: json['price'] as String?,
      );
}

/// Order data model matching the Order History layout and API-ready schema.
class OrderModel {
  final String id;
  final String deliveryStatus;
  final String amount;
  final String date;
  final String time;
  final List<OrderProductItem> products;
  final bool isDelivered;

  const OrderModel({
    required this.id,
    required this.deliveryStatus,
    required this.amount,
    required this.date,
    required this.time,
    required this.products,
    this.isDelivered = true,
  });

  /// Formatted subtitle: "₹191 • 18 Nov, 8:51 pm"
  String get formattedSubtitle => '$amount • $date, $time';

  Map<String, dynamic> toJson() => <String, dynamic>{
        'id': id,
        'deliveryStatus': deliveryStatus,
        'amount': amount,
        'date': date,
        'time': time,
        'products': products.map((p) => p.toJson()).toList(),
        'isDelivered': isDelivered,
      };

  factory OrderModel.fromJson(Map<String, dynamic> json) => OrderModel(
        id: json['id'] as String,
        deliveryStatus: json['deliveryStatus'] as String,
        amount: json['amount'] as String,
        date: json['date'] as String,
        time: json['time'] as String,
        products: (json['products'] as List<dynamic>?)
                ?.map((e) =>
                    OrderProductItem.fromJson(e as Map<String, dynamic>))
                .toList() ??
            const <OrderProductItem>[],
        isDelivered: json['isDelivered'] as bool? ?? true,
      );
}
