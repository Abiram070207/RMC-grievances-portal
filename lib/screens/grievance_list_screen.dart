import 'package:flutter/material.dart';
import '../models/grievance_model.dart';
import '../widgets/grievance_card.dart';
import '../utils/app_colors.dart';
import 'grievance_detail_screen.dart';

class GrievanceListScreen extends StatelessWidget {
  final String title;
  final List<GrievanceModel> grievances;

  const GrievanceListScreen({
    super.key,
    required this.title,
    required this.grievances,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      backgroundColor: AppColors.background,
      body: grievances.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.inbox, size: 64, color: AppColors.secondaryText.withValues(alpha: 0.5)),
                  const SizedBox(height: 16),
                  const Text(
                    'No requests found in this category.',
                    style: TextStyle(color: AppColors.secondaryText, fontSize: 16),
                  ),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: grievances.length,
              itemBuilder: (context, index) {
                final g = grievances[index];
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12.0),
                  child: GrievanceCard(
                    grievance: g,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => GrievanceDetailScreen(grievance: g),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
    );
  }
}
