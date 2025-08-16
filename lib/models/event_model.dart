class EventModel {
  final String? id;
  final String name;
  final String? description;
  final DateTime date;
  final String startTime;
  final String endTime;
  final String location;
  final String? organizerId;
  final Map<String, dynamic>? organizer;
  final int totalTickets;
  final int ticketsSold;
  final double ticketPrice;
  final String status;
  final String? coverImage;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  EventModel({
    this.id,
    required this.name,
    this.description,
    required this.date,
    required this.startTime,
    required this.endTime,
    required this.location,
    this.organizerId,
    this.organizer,
    required this.totalTickets,
    this.ticketsSold = 0,
    required this.ticketPrice,
    this.status = 'upcoming',
    this.coverImage,
    this.createdAt,
    this.updatedAt,
  });

  // Convert from JSON
  factory EventModel.fromJson(Map<String, dynamic> json) {
    return EventModel(
      id: json['_id'] ?? json['id'],
      name: json['name'] ?? '',
      description: json['description'],
      date: json['date'] != null
          ? DateTime.parse(json['date'])
          : DateTime.now(),
      startTime: json['startTime'] ?? '',
      endTime: json['endTime'] ?? '',
      location: json['location'] ?? '',
      organizerId: json['organizer'] is String
          ? json['organizer']
          : (json['organizer'] is Map ? json['organizer']['_id'] : null),
      organizer: json['organizer'] is Map ? json['organizer'] : null,
      totalTickets: json['totalTickets'] ?? 0,
      ticketsSold: json['ticketsSold'] ?? 0,
      ticketPrice: (json['ticketPrice'] ?? 0).toDouble(),
      status: json['status'] ?? 'upcoming',
      coverImage: json['coverImage'],
      createdAt: json['createdAt'] != null
          ? DateTime.parse(json['createdAt'])
          : null,
      updatedAt: json['updatedAt'] != null
          ? DateTime.parse(json['updatedAt'])
          : null,
    );
  }

  // Convert to JSON
  Map<String, dynamic> toJson() {
    return {
      if (id != null) '_id': id,
      'name': name,
      if (description != null) 'description': description,
      'date': date.toIso8601String(),
      'startTime': startTime,
      'endTime': endTime,
      'location': location,
      if (organizerId != null) 'organizer': organizerId,
      'totalTickets': totalTickets,
      'ticketsSold': ticketsSold,
      'ticketPrice': ticketPrice,
      'status': status,
      if (coverImage != null) 'coverImage': coverImage,
      if (createdAt != null) 'createdAt': createdAt!.toIso8601String(),
      if (updatedAt != null) 'updatedAt': updatedAt!.toIso8601String(),
    };
  }

  // Convenience getters
  String get organizerName {
    if (organizer != null && organizer!['name'] != null) {
      return organizer!['name'];
    }
    return 'Unknown Organizer';
  }

  double get revenue => ticketsSold * ticketPrice;

  int get availableTickets => totalTickets - ticketsSold;

  bool get isSoldOut => ticketsSold >= totalTickets;

  bool get isUpcoming => status == 'upcoming' && date.isAfter(DateTime.now());

  bool get isActive => status == 'active';

  bool get isCompleted =>
      status == 'completed' || date.isBefore(DateTime.now());

  bool get isCancelled => status == 'cancelled';

  // Copy with method for updates
  EventModel copyWith({
    String? id,
    String? name,
    String? description,
    DateTime? date,
    String? startTime,
    String? endTime,
    String? location,
    String? organizerId,
    Map<String, dynamic>? organizer,
    int? totalTickets,
    int? ticketsSold,
    double? ticketPrice,
    String? status,
    String? coverImage,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return EventModel(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      date: date ?? this.date,
      startTime: startTime ?? this.startTime,
      endTime: endTime ?? this.endTime,
      location: location ?? this.location,
      organizerId: organizerId ?? this.organizerId,
      organizer: organizer ?? this.organizer,
      totalTickets: totalTickets ?? this.totalTickets,
      ticketsSold: ticketsSold ?? this.ticketsSold,
      ticketPrice: ticketPrice ?? this.ticketPrice,
      status: status ?? this.status,
      coverImage: coverImage ?? this.coverImage,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  String toString() {
    return 'EventModel(id: $id, name: $name, date: $date, location: $location, status: $status)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is EventModel && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;
}
