import 'dart:io';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:image_picker/image_picker.dart';
import '../providers/grievance_provider.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_text_field.dart';
import '../utils/app_colors.dart';

class CreateGrievanceScreen extends StatefulWidget {
  const CreateGrievanceScreen({super.key});

  @override
  State<CreateGrievanceScreen> createState() => _CreateGrievanceScreenState();
}

class _CreateGrievanceScreenState extends State<CreateGrievanceScreen> {
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  String _selectedDepartment = 'IT';
  
  File? _selectedImage;
  final ImagePicker _picker = ImagePicker();

  final List<String> _departments = [
    'IT',
    'Facilities',
    'Academics',
    'Hostel',
    'Administration'
  ];

  Future<void> _pickImage() async {
    final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      setState(() {
        _selectedImage = File(image.path);
      });
    }
  }

  Future<void> _submitGrievance() async {
    if (_titleController.text.isEmpty || _descriptionController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill all fields')),
      );
      return;
    }

    try {
      await context.read<GrievanceProvider>().addGrievance(
        _titleController.text,
        _descriptionController.text,
        _selectedDepartment,
        _selectedImage?.path, // Image path optional
      );
      if (mounted) {
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Grievance created successfully')),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: $e')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('New Complaint', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            CustomTextField(
              label: 'Title',
              hint: 'Brief title of the issue',
              controller: _titleController,
            ),
            const SizedBox(height: 16),
            const Text(
              'Department',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: AppColors.card,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppColors.secondaryText.withValues(alpha: 0.2)),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  value: _selectedDepartment,
                  isExpanded: true,
                  icon: const Icon(Icons.keyboard_arrow_down),
                  items: _departments.map((String dept) {
                    return DropdownMenuItem<String>(
                      value: dept,
                      child: Text(dept),
                    );
                  }).toList(),
                  onChanged: (String? newValue) {
                    if (newValue != null) {
                      setState(() {
                        _selectedDepartment = newValue;
                      });
                    }
                  },
                ),
              ),
            ),
            const SizedBox(height: 16),
            CustomTextField(
              label: 'Description',
              hint: 'Detailed description',
              controller: _descriptionController,
              maxLines: 5,
            ),
            const SizedBox(height: 24),
            GestureDetector(
              onTap: _pickImage,
              child: Container(
                height: 120,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: AppColors.card,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: AppColors.secondaryText.withValues(alpha: 0.2),
                  ),
                ),
                child: _selectedImage != null
                    ? ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.file(_selectedImage!, fit: BoxFit.cover),
                      )
                    : Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.camera_alt, color: AppColors.secondaryText.withValues(alpha: 0.5), size: 32),
                          const SizedBox(height: 8),
                          Text(
                            'Tap to upload image (Optional)',
                            style: TextStyle(color: AppColors.secondaryText.withValues(alpha: 0.7)),
                          ),
                        ],
                      ),
              ),
            ),
            const SizedBox(height: 32),
            CustomButton(
              text: 'Submit Grievance',
              onPressed: _submitGrievance,
            ),
          ],
        ),
      ),
    );
  }
}
