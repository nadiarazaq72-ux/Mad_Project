import 'dart:convert';

class Complaint {
  late String id;
  final String category;
  final String description;
  final List<String> images;
  String status;
  final String userId;
  final DateTime createdAt;
  DateTime updatedAt;

  Complaint({
    String id = '',
    required this.category,
    required this.description,
    this.images = const [],
    this.status = 'Submitted',
    required this.userId,
    DateTime? createdAt,
    DateTime? updatedAt,
  })  : createdAt = createdAt ?? DateTime.now(),
        updatedAt = updatedAt ?? (createdAt ?? DateTime.now()) {
    this.id = id.isEmpty ? _generateId() : id;
  }

  static String _generateId() {
    return 'complaint_${DateTime.now().millisecondsSinceEpoch}';
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'category': category,
      'description': description,
      'images': images,
      'status': status,
      'userId': userId,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }

  factory Complaint.fromMap(Map<String, dynamic> map) {
    return Complaint(
      id: map['id'] ?? '',
      category: map['category'] ?? '',
      description: map['description'] ?? '',
      images: List<String>.from(map['images'] ?? []),
      status: map['status'] ?? 'Submitted',
      userId: map['userId'] ?? '',
      createdAt: map['createdAt'] != null ? DateTime.parse(map['createdAt']) : DateTime.now(),
      updatedAt: map['updatedAt'] != null ? DateTime.parse(map['updatedAt']) : DateTime.now(),
    );
  }

  String toJson() => json.encode(toMap());

  factory Complaint.fromJson(String source) => Complaint.fromMap(json.decode(source));
}
