class OrderModel {
  final String id;
  final double total;
  final String status;
  final DateTime date;

  OrderModel({
    required this.id,
    required this.total,
    required this.status,
    required this.date,
  });
}
