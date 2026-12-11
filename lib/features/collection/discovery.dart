class Discovery {
  const Discovery({
    required this.id,
    required this.placeId,
    required this.userId,
    required this.status,
    required this.rating,
    required this.notes,
    required this.createdAt,
    this.plannedDate,
    this.visitedDate,
  });

  final String id;
  final String placeId;
  final String userId;
  final String status;
  final double rating;
  final String notes;
  final DateTime createdAt;
  final DateTime? plannedDate;
  final DateTime? visitedDate;

  bool get isVisited => status == 'visited';

  factory Discovery.fromJson(Map<String, dynamic> json) {
    return Discovery(
      id: json['id'] as String,
      placeId: json['placeId'] as String,
      userId: json['userId'] as String,
      status: json['status'] as String,
      rating: (json['rating'] as num).toDouble(),
      notes: json['notes'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
      plannedDate: _parseDate(json['plannedDate']),
      visitedDate: _parseDate(json['visitedDate']),
    );
  }

  static DateTime? _parseDate(dynamic value) {
    if (value == null) return null;
    return DateTime.parse(value as String);
  }

  static String? _dateOnly(DateTime? date) {
    if (date == null) return null;
    return date.toIso8601String().split('T').first;
  }

  Map<String, dynamic> toJson() {
    return {
      if (id.isNotEmpty) 'id': id,
      'placeId': placeId,
      'userId': userId,
      'status': status,
      'rating': rating,
      'notes': notes,
      'plannedDate': _dateOnly(plannedDate),
      'visitedDate': _dateOnly(visitedDate),
      'createdAt': createdAt.toUtc().toIso8601String(),
    };
  }

  Discovery copyWith({
    String? id,
    String? placeId,
    String? userId,
    String? status,
    double? rating,
    String? notes,
    DateTime? createdAt,
    DateTime? plannedDate,
    DateTime? visitedDate,
    bool clearPlannedDate = false,
    bool clearVisitedDate = false,
  }) {
    return Discovery(
      id: id ?? this.id,
      placeId: placeId ?? this.placeId,
      userId: userId ?? this.userId,
      status: status ?? this.status,
      rating: rating ?? this.rating,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
      plannedDate: clearPlannedDate ? null : plannedDate ?? this.plannedDate,
      visitedDate: clearVisitedDate ? null : visitedDate ?? this.visitedDate,
    );
  }
}
