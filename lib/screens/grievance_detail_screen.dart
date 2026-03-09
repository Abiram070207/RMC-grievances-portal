import 'package:flutter/material.dart';
import '../models/grievance_model.dart';
import '../widgets/status_badge.dart';
import '../utils/app_colors.dart';
import 'package:intl/intl.dart';

class GrievanceDetailScreen extends StatelessWidget {
  final GrievanceModel grievance;

  const GrievanceDetailScreen({super.key, required this.grievance});

  String _formatDate(DateTime date) {
    return DateFormat('dd MMM yyyy, hh:mm a').format(date);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                StatusBadge(status: grievance.status),
                Text(
                  _formatDate(grievance.createdAt),
                  style: const TextStyle(
                    color: AppColors.secondaryText,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            Text(
              grievance.title,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: AppColors.primary,
              ),
            ),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: AppColors.accent.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                'Department: ${grievance.department}',
                style: const TextStyle(
                  color: AppColors.accent,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'Description',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColors.primary,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              grievance.description,
              style: const TextStyle(
                fontSize: 16,
                height: 1.5,
                color: AppColors.text,
              ),
            ),
            const SizedBox(height: 32),
            const Text(
              'Status Timeline',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColors.primary,
              ),
            ),
            const SizedBox(height: 16),
            _buildTimelineItem(
              'Submitted',
              _formatDate(grievance.createdAt),
              true,
              false,
            ),
            _buildTimelineItem(
              'Under Verification',
              grievance.verifiedAt != null ? _formatDate(grievance.verifiedAt!) : 'Pending Action',
              grievance.verifiedAt != null || grievance.status == GrievanceStatus.completed || grievance.status == GrievanceStatus.inProgress,
              false,
            ),
            _buildTimelineItem(
              'Work in Progress',
              grievance.inProgressAt != null ? _formatDate(grievance.inProgressAt!) : 'Waiting for Assignment',
              grievance.inProgressAt != null || grievance.status == GrievanceStatus.completed,
              false,
            ),
            _buildTimelineItem(
              'Completed',
              grievance.completedAt != null ? _formatDate(grievance.completedAt!) : 'Resolution Pending',
              grievance.status == GrievanceStatus.completed,
              true,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTimelineItem(String title, String subtitle, bool isCompleted, bool isLast) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: [
            Container(
              width: 16,
              height: 16,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isCompleted ? AppColors.accent : AppColors.secondaryText.withValues(alpha: 0.3),
              ),
            ),
            if (!isLast) 
              Container(
                width: 2,
                height: 40,
                color: isCompleted ? AppColors.accent : AppColors.secondaryText.withValues(alpha: 0.3),
              ),
          ],
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: isCompleted ? AppColors.text : AppColors.secondaryText,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                subtitle,
                style: const TextStyle(
                  fontSize: 14,
                  color: AppColors.secondaryText,
                ),
              ),
              const SizedBox(height: 16), // Spacing below
            ],
          ),
        ),
      ],
    );
  }
}
