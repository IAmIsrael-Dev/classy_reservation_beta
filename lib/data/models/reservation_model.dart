class Reservation {
  final String id;
  final String restaurantId;
  final String restaurantName;
  final String restaurantImageUrl;
  final DateTime date;
  final String time;
  final int guests;
  final ReservationStatus status;
  final String confirmationNumber;
  final String? specialRequests;
  final String totalCost;
  final String? depositPaid;
  final int? rating;
  final bool? reviewSubmitted;

  Reservation({
    required this.id,
    required this.restaurantId,
    required this.restaurantName,
    required this.restaurantImageUrl,
    required this.date,
    required this.time,
    required this.guests,
    required this.status,
    required this.confirmationNumber,
    this.specialRequests,
    required this.totalCost,
    this.depositPaid,
    this.rating,
    this.reviewSubmitted,
  });

  factory Reservation.fromJson(Map<String, dynamic> json) {
    return Reservation(
      id: json['id'],
      restaurantId: json['restaurantId'],
      restaurantName: json['restaurantName'],
      restaurantImageUrl: json['restaurantImageUrl'],
      date: DateTime.parse(json['date']),
      time: json['time'],
      guests: json['guests'],
      status: ReservationStatus.values.firstWhere(
        (e) => e.toString() == 'ReservationStatus.${json['status']}',
      ),
      confirmationNumber: json['confirmationNumber'],
      specialRequests: json['specialRequests'],
      totalCost: json['totalCost'],
      depositPaid: json['depositPaid'],
      rating: json['rating'],
      reviewSubmitted: json['reviewSubmitted'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'restaurantId': restaurantId,
      'restaurantName': restaurantName,
      'restaurantImageUrl': restaurantImageUrl,
      'date': date.toIso8601String(),
      'time': time,
      'guests': guests,
      'status': status.toString().split('.').last,
      'confirmationNumber': confirmationNumber,
      'specialRequests': specialRequests,
      'totalCost': totalCost,
      'depositPaid': depositPaid,
      'rating': rating,
      'reviewSubmitted': reviewSubmitted,
    };
  }
}

enum ReservationStatus { upcoming, completed, cancelled, noShow }
