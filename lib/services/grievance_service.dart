import '../models/grievance_model.dart';

class GrievanceService {
  final List<GrievanceModel> _mockGrievances = [
    GrievanceModel(
      id: 'g_1',
      title: 'WiFi Down in Library',
      description: 'The WiFi on the 3rd floor is not working properly.',
      department: 'IT',
      status: GrievanceStatus.pending,
      createdAt: DateTime.now().subtract(const Duration(days: 1)),
    ),
    GrievanceModel(
      id: 'g_2',
      title: 'Hostel Water Issue',
      description: 'No hot water in Block A.',
      department: 'Facilities',
      status: GrievanceStatus.inProgress,
      createdAt: DateTime.now().subtract(const Duration(days: 2)),
      verifiedAt: DateTime.now().subtract(const Duration(days: 1)),
      inProgressAt: DateTime.now().subtract(const Duration(hours: 12)),
    )
  ];

  Future<List<GrievanceModel>> fetchGrievances() async {
    await Future.delayed(const Duration(seconds: 1));
    return _mockGrievances;
  }

  Future<void> addGrievance(GrievanceModel grievance) async {
    await Future.delayed(const Duration(seconds: 1));
    _mockGrievances.insert(0, grievance);
  }

  Future<void> updateGrievanceStatus(String id, GrievanceStatus newStatus, {String? completionImageUrl}) async {
    await Future.delayed(const Duration(milliseconds: 500));
    final index = _mockGrievances.indexWhere((g) => g.id == id);
    if (index != -1) {
      final old = _mockGrievances[index];
      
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

      _mockGrievances[index] = GrievanceModel(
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
    }
  }
}
