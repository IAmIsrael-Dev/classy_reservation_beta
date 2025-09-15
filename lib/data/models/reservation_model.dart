import '../../domain/entities/reservation.dart';

class ReservationModel extends Reservation {
  const ReservationModel({
    required super.id,
    required super.userId,
    required super.restaurantId,
    required super.restaurantName,
    required super.restaurantImageUrl,
    required super.dateTime,
    required super.partySize,
    required super.status,
    super.specialRequests,
    super.tablePreference,
    super.occasion,
    required super.createdAt,
    super.updatedAt,
    super.confirmationNumber,
    required super.contact,
    super.details,
  });

  factory ReservationModel.fromFirestore(Map<String, dynamic> data, String id) {
    return ReservationModel(
      id: id,
      userId: data['userId'] ?? '',
      restaurantId: data['restaurantId'] ?? '',
      restaurantName: data['restaurantName'] ?? '',
      restaurantImageUrl: data['restaurantImageUrl'] ?? '',
      dateTime: _parseDateTime(data['dateTime']),
      partySize: data['partySize'] ?? 1,
      status: ReservationStatus.values.firstWhere(
        (e) => e.toString().split('.').last == (data['status'] ?? 'pending'),
        orElse: () => ReservationStatus.pending,
      ),
      specialRequests: data['specialRequests'],
      tablePreference: data['tablePreference'],
      occasion: data['occasion'],
      createdAt: _parseDateTime(data['createdAt']),
      updatedAt: _parseDateTime(data['updatedAt']),
      confirmationNumber: data['confirmationNumber'],
      contact: ReservationContactModel.fromMap(data['contact'] ?? {}),
      details: data['details'] != null
          ? ReservationDetailsModel.fromMap(data['details'])
          : null,
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'userId': userId,
      'restaurantId': restaurantId,
      'restaurantName': restaurantName,
      'restaurantImageUrl': restaurantImageUrl,
      'dateTime': dateTime.toIso8601String(),
      'partySize': partySize,
      'status': status.toString().split('.').last,
      'specialRequests': specialRequests,
      'tablePreference': tablePreference,
      'occasion': occasion,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt?.toIso8601String(),
      'confirmationNumber': confirmationNumber,
      'contact': (contact as ReservationContactModel).toMap(),
      'details': details != null
          ? (details as ReservationDetailsModel).toMap()
          : null,
    };
  }

  @override
  ReservationModel copyWith({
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
    return ReservationModel(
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

  static DateTime _parseDateTime(dynamic data) {
    if (data == null) return DateTime.now();
    if (data is String) return DateTime.parse(data);
    if (data is DateTime) return data;
    return DateTime.now();
  }
}

class ReservationContactModel extends ReservationContact {
  const ReservationContactModel({
    required super.name,
    required super.email,
    required super.phone,
  });

  factory ReservationContactModel.fromMap(Map<String, dynamic> data) {
    return ReservationContactModel(
      name: data['name'] ?? '',
      email: data['email'] ?? '',
      phone: data['phone'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {'name': name, 'email': email, 'phone': phone};
  }

  @override
  ReservationContactModel copyWith({
    String? name,
    String? email,
    String? phone,
  }) {
    return ReservationContactModel(
      name: name ?? this.name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
    );
  }
}

class ReservationDetailsModel extends ReservationDetails {
  const ReservationDetailsModel({
    super.tableNumber,
    super.serverName,
    super.checkedInAt,
    super.seatedAt,
    super.estimatedDuration,
    super.additionalInfo,
  });

  factory ReservationDetailsModel.fromMap(Map<String, dynamic> data) {
    return ReservationDetailsModel(
      tableNumber: data['tableNumber'],
      serverName: data['serverName'],
      checkedInAt: data['checkedInAt'] != null
          ? DateTime.parse(data['checkedInAt'])
          : null,
      seatedAt: data['seatedAt'] != null
          ? DateTime.parse(data['seatedAt'])
          : null,
      estimatedDuration: data['estimatedDuration'] != null
          ? Duration(minutes: data['estimatedDuration'])
          : null,
      additionalInfo: data['additionalInfo'] != null
          ? Map<String, dynamic>.from(data['additionalInfo'])
          : null,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'tableNumber': tableNumber,
      'serverName': serverName,
      'checkedInAt': checkedInAt?.toIso8601String(),
      'seatedAt': seatedAt?.toIso8601String(),
      'estimatedDuration': estimatedDuration?.inMinutes,
      'additionalInfo': additionalInfo,
    };
  }

  @override
  ReservationDetailsModel copyWith({
    String? tableNumber,
    String? serverName,
    DateTime? checkedInAt,
    DateTime? seatedAt,
    Duration? estimatedDuration,
    Map<String, dynamic>? additionalInfo,
  }) {
    return ReservationDetailsModel(
      tableNumber: tableNumber ?? this.tableNumber,
      serverName: serverName ?? this.serverName,
      checkedInAt: checkedInAt ?? this.checkedInAt,
      seatedAt: seatedAt ?? this.seatedAt,
      estimatedDuration: estimatedDuration ?? this.estimatedDuration,
      additionalInfo: additionalInfo ?? this.additionalInfo,
    );
  }
}
