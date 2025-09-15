import 'package:equatable/equatable.dart';

enum ReservationStatus { pending, confirmed, cancelled, completed, noShow }

class Reservation extends Equatable {
  final String id;
  final String userId;
  final String restaurantId;
  final String restaurantName;
  final String restaurantImageUrl;
  final DateTime dateTime;
  final int partySize;
  final ReservationStatus status;
  final String? specialRequests;
  final String? tablePreference;
  final String? occasion;
  final DateTime createdAt;
  final DateTime? updatedAt;
  final String? confirmationNumber;
  final ReservationContact contact;
  final ReservationDetails? details;

  const Reservation({
    required this.id,
    required this.userId,
    required this.restaurantId,
    required this.restaurantName,
    required this.restaurantImageUrl,
    required this.dateTime,
    required this.partySize,
    required this.status,
    this.specialRequests,
    this.tablePreference,
    this.occasion,
    required this.createdAt,
    this.updatedAt,
    this.confirmationNumber,
    required this.contact,
    this.details,
  });

  String get statusDisplayName {
    switch (status) {
      case ReservationStatus.pending:
        return 'Pending';
      case ReservationStatus.confirmed:
        return 'Confirmed';
      case ReservationStatus.cancelled:
        return 'Cancelled';
      case ReservationStatus.completed:
        return 'Completed';
      case ReservationStatus.noShow:
        return 'No Show';
    }
  }

  bool get canBeCancelled {
    return status == ReservationStatus.pending ||
        status == ReservationStatus.confirmed;
  }

  bool get canBeModified {
    return status == ReservationStatus.pending ||
        status == ReservationStatus.confirmed;
  }

  Reservation copyWith({
    String? id,
    String? userId,
    String? restaurantId,
    String? restaurantName,
    String? restaurantImageUrl,
    DateTime? dateTime,
    int? partySize,
    ReservationStatus? status,
    String? specialRequests,
    String? tablePreference,
    String? occasion,
    DateTime? createdAt,
    DateTime? updatedAt,
    String? confirmationNumber,
    ReservationContact? contact,
    ReservationDetails? details,
  }) {
    return Reservation(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      restaurantId: restaurantId ?? this.restaurantId,
      restaurantName: restaurantName ?? this.restaurantName,
      restaurantImageUrl: restaurantImageUrl ?? this.restaurantImageUrl,
      dateTime: dateTime ?? this.dateTime,
      partySize: partySize ?? this.partySize,
      status: status ?? this.status,
      specialRequests: specialRequests ?? this.specialRequests,
      tablePreference: tablePreference ?? this.tablePreference,
      occasion: occasion ?? this.occasion,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      confirmationNumber: confirmationNumber ?? this.confirmationNumber,
      contact: contact ?? this.contact,
      details: details ?? this.details,
    );
  }

  @override
  List<Object?> get props => [
    id,
    userId,
    restaurantId,
    restaurantName,
    restaurantImageUrl,
    dateTime,
    partySize,
    status,
    specialRequests,
    tablePreference,
    occasion,
    createdAt,
    updatedAt,
    confirmationNumber,
    contact,
    details,
  ];
}

class ReservationContact extends Equatable {
  final String name;
  final String email;
  final String phone;

  const ReservationContact({
    required this.name,
    required this.email,
    required this.phone,
  });

  ReservationContact copyWith({String? name, String? email, String? phone}) {
    return ReservationContact(
      name: name ?? this.name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
    );
  }

  @override
  List<Object> get props => [name, email, phone];
}

class ReservationDetails extends Equatable {
  final String? tableNumber;
  final String? serverName;
  final DateTime? checkedInAt;
  final DateTime? seatedAt;
  final Duration? estimatedDuration;
  final Map<String, dynamic>? additionalInfo;

  const ReservationDetails({
    this.tableNumber,
    this.serverName,
    this.checkedInAt,
    this.seatedAt,
    this.estimatedDuration,
    this.additionalInfo,
  });

  ReservationDetails copyWith({
    String? tableNumber,
    String? serverName,
    DateTime? checkedInAt,
    DateTime? seatedAt,
    Duration? estimatedDuration,
    Map<String, dynamic>? additionalInfo,
  }) {
    return ReservationDetails(
      tableNumber: tableNumber ?? this.tableNumber,
      serverName: serverName ?? this.serverName,
      checkedInAt: checkedInAt ?? this.checkedInAt,
      seatedAt: seatedAt ?? this.seatedAt,
      estimatedDuration: estimatedDuration ?? this.estimatedDuration,
      additionalInfo: additionalInfo ?? this.additionalInfo,
    );
  }

  @override
  List<Object?> get props => [
    tableNumber,
    serverName,
    checkedInAt,
    seatedAt,
    estimatedDuration,
    additionalInfo,
  ];
}
