import 'package:cloud_firestore/cloud_firestore.dart';

class CrimeReport {
  final String id;
  final String type;
  final String description;
  final String location;
  final String? victimName;
  final String? victimPhone;
  final String? imageUrl;
  final double? latitude;
  final double? longitude;
  final String reportedBy;
  final String reportedByName;
  final DateTime reportedAt;
  final String status;

  CrimeReport({
    required this.id,
    required this.type,
    required this.description,
    required this.location,
    this.victimName,
    this.victimPhone,
    this.imageUrl,
    this.latitude,
    this.longitude,
    required this.reportedBy,
    required this.reportedByName,
    required this.reportedAt,
    required this.status,
  });

  factory CrimeReport.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return CrimeReport(
      id: doc.id,
      type: data['type'] ?? '',
      description: data['description'] ?? '',
      location: data['location'] ?? '',
      victimName: data['victimName'],
      victimPhone: data['victimPhone'],
      imageUrl: data['imageUrl'],
      latitude: data['latitude']?.toDouble(),
      longitude: data['longitude']?.toDouble(),
      reportedBy: data['reportedBy'] ?? '',
      reportedByName: data['reportedByName'] ?? 'Anonymous',
      reportedAt: (data['reportedAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
      status: data['status'] ?? 'Pending',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'type': type,
      'description': description,
      'location': location,
      'victimName': victimName,
      'victimPhone': victimPhone,
      'imageUrl': imageUrl,
      'latitude': latitude,
      'longitude': longitude,
      'reportedBy': reportedBy,
      'reportedByName': reportedByName,
      'reportedAt': Timestamp.fromDate(reportedAt),
      'status': status,
    };
  }
}
