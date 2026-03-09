import 'dart:io';
import 'package:flutter/foundation.dart'; // For kIsWeb
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../../models/grievance_model.dart';
import '../../providers/grievance_provider.dart';
import '../../widgets/status_badge.dart';
import '../../widgets/custom_button.dart';
import '../../utils/app_colors.dart';

class AdminGrievanceDetailScreen extends StatefulWidget {
  final GrievanceModel grievance;

  const AdminGrievanceDetailScreen({super.key, required this.grievance});

  @override
  State<AdminGrievanceDetailScreen> createState() => _AdminGrievanceDetailScreenState();
}

class _AdminGrievanceDetailScreenState extends State<AdminGrievanceDetailScreen> {
  bool _isUpdating = false;
  GrievanceStatus? _selectedStatus;
  File? _completionImage;
  final ImagePicker _picker = ImagePicker();

  @override
  void initState() {
    super.initState();
    _selectedStatus = widget.grievance.status;
  }

  Future<void> _pickImage() async {
    final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      setState(() {
        _completionImage = File(image.path);
      });
    }
  }

  Future<void> _updateStatus() async {
    if (_selectedStatus == GrievanceStatus.completed && _completionImage == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please upload a completion photo to mark as completed.')),
      );
      return;
    }

    setState(() => _isUpdating = true);
    try {
      await context.read<GrievanceProvider>().updateGrievanceStatus(
        widget.grievance.id, 
        _selectedStatus!,
        completionImageUrl: _completionImage?.path,
      );
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Grievance status updated')),
        );
        Navigator.pop(context);
      }
    } finally {
      if (mounted) {
        setState(() => _isUpdating = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    // Determine the most updated version of the grievance from Provider
    // if it gets modified while on this screen
    final grievances = context.watch<GrievanceProvider>().grievances;
    final currentGrievance = grievances.firstWhere(
      (g) => g.id == widget.grievance.id,
      orElse: () => widget.grievance,
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text('Review Complaint', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      backgroundColor: AppColors.background,
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 800), // Cap width for web/desktop readability
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Card(
                  color: AppColors.card,
                  elevation: 2,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  child: Padding(
                    padding: const EdgeInsets.all(24.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            StatusBadge(status: currentGrievance.status),
                            Text(
                              DateFormat('dd MMM yyyy, hh:mm a').format(currentGrievance.createdAt),
                              style: const TextStyle(
                                color: AppColors.secondaryText,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 24),
                        Text(
                          currentGrievance.title,
                          style: const TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            color: AppColors.primary,
                          ),
                        ),
                        const SizedBox(height: 16),
                        Wrap(
                          spacing: 16,
                          runSpacing: 16,
                          children: [
                            _buildInfoChip('Department', currentGrievance.department, Icons.business),
                            _buildInfoChip('Student ID', 'STU-${currentGrievance.id.substring(0, 4)}', Icons.person),
                          ],
                        ),
                        const SizedBox(height: 32),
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
                          currentGrievance.description,
                          style: const TextStyle(
                            fontSize: 16,
                            height: 1.6,
                            color: AppColors.text,
                          ),
                        ),
                        const SizedBox(height: 32),
                        const Text(
                          'Attached Evidence',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: AppColors.primary,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Container(
                          height: 200,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: AppColors.background,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: AppColors.secondaryText.withValues(alpha: 0.2)),
                          ),
                          child: currentGrievance.imageUrl != null
                              ? ClipRRect(
                                  borderRadius: BorderRadius.circular(12),
                                  child: kIsWeb 
                                      ? Image.network(
                                          currentGrievance.imageUrl!,
                                          fit: BoxFit.cover,
                                          width: double.infinity,
                                          errorBuilder: (context, error, stackTrace) =>
                                              const Center(child: Icon(Icons.broken_image)),
                                        )
                                      : Image.file(
                                          File(currentGrievance.imageUrl!), 
                                          fit: BoxFit.cover,
                                          width: double.infinity,
                                        ),
                                )
                              : Center(
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Icon(Icons.image_not_supported, 
                                          size: 48, 
                                          color: AppColors.secondaryText.withValues(alpha: 0.5)),
                                      const SizedBox(height: 8),
                                      Text(
                                        'No image was provided by student',
                                        style: TextStyle(color: AppColors.secondaryText.withValues(alpha: 0.7)),
                                      )
                                    ],
                                  ),
                                ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                if (currentGrievance.status != GrievanceStatus.completed)
                  Card(
                    color: AppColors.card,
                    elevation: 2,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    child: Padding(
                      padding: const EdgeInsets.all(24.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          const Text(
                            'Update Status',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: AppColors.primary,
                            ),
                          ),
                          const SizedBox(height: 16),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            decoration: BoxDecoration(
                              color: AppColors.background,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: AppColors.secondaryText.withValues(alpha: 0.2)),
                            ),
                            child: DropdownButtonHideUnderline(
                              child: DropdownButton<GrievanceStatus>(
                                value: _selectedStatus,
                                isExpanded: true,
                                icon: const Icon(Icons.keyboard_arrow_down),
                                items: const [
                                  DropdownMenuItem(value: GrievanceStatus.pending, child: Text('Pending')),
                                  DropdownMenuItem(value: GrievanceStatus.underVerification, child: Text('Under Verification')),
                                  DropdownMenuItem(value: GrievanceStatus.inProgress, child: Text('Work in Progress')),
                                  DropdownMenuItem(value: GrievanceStatus.completed, child: Text('Completed')),
                                ],
                                onChanged: (GrievanceStatus? newValue) {
                                  if (newValue != null) {
                                    setState(() {
                                      _selectedStatus = newValue;
                                    });
                                  }
                                },
                              ),
                            ),
                          ),
                          if (_selectedStatus == GrievanceStatus.completed) ...[
                            const SizedBox(height: 24),
                            const Text(
                              'Proof of Completion (Required)',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: AppColors.primary,
                              ),
                            ),
                            const SizedBox(height: 12),
                            GestureDetector(
                              onTap: _pickImage,
                              child: Container(
                                height: 120,
                                width: double.infinity,
                                decoration: BoxDecoration(
                                  color: AppColors.background,
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(
                                    color: _completionImage == null ? Colors.orange.withValues(alpha: 0.5) : AppColors.secondaryText.withValues(alpha: 0.2),
                                  ),
                                ),
                                child: _completionImage != null
                                    ? ClipRRect(
                                        borderRadius: BorderRadius.circular(12),
                                        child: kIsWeb 
                                            ? Image.network(
                                                _completionImage!.path,
                                                fit: BoxFit.cover,
                                                errorBuilder: (context, error, stackTrace) =>
                                                    const Center(child: Icon(Icons.broken_image)),
                                              )
                                            : Image.file(_completionImage!, fit: BoxFit.cover),
                                      )
                                    : Column(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          Icon(Icons.camera_alt, color: Colors.orange.withValues(alpha: 0.5), size: 32),
                                          const SizedBox(height: 8),
                                          Text(
                                            'Tap to upload completion image',
                                            style: TextStyle(color: Colors.orange.withValues(alpha: 0.7)),
                                          ),
                                        ],
                                      ),
                              ),
                            ),
                          ],
                          const SizedBox(height: 24),
                          CustomButton(
                            text: 'Update Status',
                            isLoading: _isUpdating,
                            onPressed: _updateStatus,
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildInfoChip(String label, String value, IconData icon) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.accent.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 20, color: AppColors.accent),
          const SizedBox(width: 8),
          Text(
            '$label: ',
            style: const TextStyle(
              color: AppColors.secondaryText,
              fontWeight: FontWeight.w500,
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              color: AppColors.accent,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
