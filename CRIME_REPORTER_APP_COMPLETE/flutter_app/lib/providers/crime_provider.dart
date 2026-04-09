import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'dart:io';
import '../models/crime_report.dart';

class CrimeProvider with ChangeNotifier {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseStorage _storage = FirebaseStorage.instance;

  List<CrimeReport> _crimes = [];
  List<CrimeReport> _filteredCrimes = [];
  bool _isLoading = false;
  String? _errorMessage;
  String _selectedFilter = 'All';

  List<CrimeReport> get crimes => _filteredCrimes;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  String get selectedFilter => _selectedFilter;

  // Fetch all crime reports
  Future<void> fetchCrimes() async {
    try {
      _isLoading = true;
      notifyListeners();

      final querySnapshot = await _firestore
          .collection('crime_reports')
          .orderBy('reportedAt', descending: true)
          .get();

      _crimes = querySnapshot.docs
          .map((doc) => CrimeReport.fromFirestore(doc))
          .toList();

      _applyFilter(_selectedFilter);

      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _isLoading = false;
      _errorMessage = 'Failed to load reports: $e';
      notifyListeners();
    }
  }

  // Report a new crime
  Future<bool> reportCrime({
    required String type,
    required String description,
    required String location,
    String? victimName,
    String? victimPhone,
    File? image,
    double? latitude,
    double? longitude,
  }) async {
    try {
      _isLoading = true;
      _errorMessage = null;
      notifyListeners();

      String? imageUrl;
      if (image != null) {
        imageUrl = await _uploadImage(image);
      }

      final user = FirebaseAuth.instance.currentUser;
      if (user == null) {
        throw Exception('User not authenticated');
      }

      await _firestore.collection('crime_reports').add({
        'type': type,
        'description': description,
        'location': location,
        'victimName': victimName,
        'victimPhone': victimPhone,
        'imageUrl': imageUrl,
        'latitude': latitude,
        'longitude': longitude,
        'reportedBy': user.uid,
        'reportedByName': user.displayName ?? 'Anonymous',
        'reportedAt': FieldValue.serverTimestamp(),
        'status': 'Pending',
      });

      await fetchCrimes();

      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _isLoading = false;
      _errorMessage = 'Failed to report crime: $e';
      notifyListeners();
      return false;
    }
  }

  // Upload image to Firebase Storage
  Future<String> _uploadImage(File image) async {
    try {
      final fileName = DateTime.now().millisecondsSinceEpoch.toString();
      final ref = _storage.ref().child('crime_images/$fileName.jpg');
      await ref.putFile(image);
      return await ref.getDownloadURL();
    } catch (e) {
      throw Exception('Failed to upload image: $e');
    }
  }

  // Apply filter
  void applyFilter(String filter) {
    _selectedFilter = filter;
    _applyFilter(filter);
    notifyListeners();
  }

  void _applyFilter(String filter) {
    if (filter == 'All') {
      _filteredCrimes = List.from(_crimes);
    } else {
      _filteredCrimes = _crimes.where((crime) => crime.type == filter).toList();
    }
  }

  // Get crime types
  List<String> getCrimeTypes() {
    return [
      'All',
      'Theft',
      'Accident',
      'Harassment',
      'Violence',
      'Property Damage',
      'Missing Person',
      'Other'
    ];
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}
