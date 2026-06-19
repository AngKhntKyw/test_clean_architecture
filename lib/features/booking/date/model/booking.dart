class Booking {
  final int id;
  final String serviceName;

  const Booking({required this.id, required this.serviceName});

  factory Booking.fromJson(Map<String, dynamic> json) {
    return Booking(
      id: json['id'] as int,
      serviceName: json['serviceName'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'serviceName': serviceName};
  }

  Booking copyWith({int? id, String? serviceName}) {
    return Booking(
      id: id ?? this.id,
      serviceName: serviceName ?? this.serviceName,
    );
  }
}
