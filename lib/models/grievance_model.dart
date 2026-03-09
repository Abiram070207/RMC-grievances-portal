enum GrievanceStatus { pending, underVerification, inProgress, completed }

class GrievanceModel {
  final String id;
  final String title;
  final String description;
  final String department;
  final GrievanceStatus status;
  final DateTime createdAt;
  final DateTime? verifiedAt;
  final DateTime? inProgressAt;
  final DateTime? completedAt;
  final String? imageUrl;
  final String? completionImageUrl;

  GrievanceModel({
    required this.id,
    required this.title,
    required this.description,
    required this.department,
    required this.status,
    required this.createdAt,
    this.verifiedAt,
    this.inProgressAt,
    this.completedAt,
    this.imageUrl,
    this.completionImageUrl,
  });
}
