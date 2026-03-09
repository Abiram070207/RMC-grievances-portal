import 'package:flutter/foundation.dart';
import '../models/grievance_model.dart';
import '../services/grievance_service.dart';

class GrievanceProvider with ChangeNotifier {
  final GrievanceService _service = GrievanceService();
  List<GrievanceModel> _grievances = [];
  bool _isLoading = false;

  List<GrievanceModel> get grievances => _grievances;
  bool get isLoading => _isLoading;

  Future<void> fetchGrievances() async {
    _isLoading = true;
    // Don't notify listeners aggressively if reloading; maybe skip or only show indicator on first load.
    notifyListeners();

    try {
      _grievances = await _service.fetchGrievances();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> addGrievance(String title, String description, String department, String? imagePath) async {
    final newGrievance = GrievanceModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: title,
      description: description,
      department: department,
      status: GrievanceStatus.pending,
      createdAt: DateTime.now(),
      imageUrl: imagePath,
    );
    
    await _service.addGrievance(newGrievance);
    // Add locally to the top
    _grievances.insert(0, newGrievance);
    notifyListeners();
  }

  Future<void> updateGrievanceStatus(String id, GrievanceStatus newStatus, {String? completionImageUrl}) async {
    await _service.updateGrievanceStatus(id, newStatus, completionImageUrl: completionImageUrl);
    final index = _grievances.indexWhere((g) => g.id == id);
    if (index != -1) {
      final old = _grievances[index];
      
      DateTime? newVerifiedAt = old.verifiedAt;
      DateTime? newInProgressAt = old.inProgressAt;
      DateTime? newCompletedAt = old.completedAt;

      if (newStatus == GrievanceStatus.underVerification && old.status != GrievanceStatus.underVerification) {
         newVerifiedAt = DateTime.now();
      } else if (newStatus == GrievanceStatus.inProgress && old.status != GrievanceStatus.inProgress) {
         newInProgressAt = DateTime.now();
      } else if (newStatus == GrievanceStatus.completed && old.status != GrievanceStatus.completed) {
         newCompletedAt = DateTime.now();
      }

      _grievances[index] = GrievanceModel(
        id: old.id,
        title: old.title,
        description: old.description,
        department: old.department,
        status: newStatus,
        createdAt: old.createdAt,
        verifiedAt: newVerifiedAt,
        inProgressAt: newInProgressAt,
        completedAt: newCompletedAt,
        imageUrl: old.imageUrl,
        completionImageUrl: completionImageUrl ?? old.completionImageUrl,
      );
      notifyListeners();
    }
  }
}
