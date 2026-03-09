import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../../providers/grievance_provider.dart';
import '../../models/grievance_model.dart';
import '../../widgets/status_badge.dart';
import '../../utils/app_colors.dart';
import 'admin_grievance_detail_screen.dart';

class AdminPendingComplaintsScreen extends StatefulWidget {
  const AdminPendingComplaintsScreen({super.key});

  @override
  State<AdminPendingComplaintsScreen> createState() => _AdminPendingComplaintsScreenState();
}

class _AdminPendingComplaintsScreenState extends State<AdminPendingComplaintsScreen> {
  String _selectedDepartment = 'All';
  final List<String> _departments = ['All', 'IT', 'Facilities', 'Academics', 'Hostel', 'Administration'];
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<GrievanceProvider>().fetchGrievances();
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<GrievanceProvider>();
    final pendingGrievances = provider.grievances.where((g) {
      final isPendingStatus = g.status == GrievanceStatus.pending || g.status == GrievanceStatus.underVerification;
      final matchesDept = _selectedDepartment == 'All' || g.department == _selectedDepartment;
      return isPendingStatus && matchesDept;
    }).toList();

    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Pending Complaints',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primary,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: AppColors.card,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: AppColors.secondaryText.withValues(alpha: 0.2)),
                ),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    value: _selectedDepartment,
                    icon: const Icon(Icons.filter_list),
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
            ],
          ),
          const SizedBox(height: 24),
          Expanded(
            child: provider.isLoading
                ? const Center(child: CircularProgressIndicator())
                : pendingGrievances.isEmpty
                    ? const Center(
                        child: Text(
                          'No pending complaints to review',
                          style: TextStyle(color: AppColors.secondaryText, fontSize: 16),
                        ),
                      )
                    : Card(
                        color: AppColors.card,
                        elevation: 2,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: SingleChildScrollView(
                              child: DataTable(
                                headingTextStyle: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.primary,
                                ),
                                dataRowMinHeight: 60,
                                dataRowMaxHeight: 60,
                                columns: const [
                                  DataColumn(label: Text('ID')),
                                  DataColumn(label: Text('Title')),
                                  DataColumn(label: Text('Department')),
                                  DataColumn(label: Text('Status')),
                                  DataColumn(label: Text('Date Submitted')),
                                  DataColumn(label: Text('Action')),
                                ],
                                rows: pendingGrievances.map((g) {
                                  return DataRow(
                                    cells: [
                                      DataCell(Text(g.id.substring(0, 3))),
                                      DataCell(
                                        SizedBox(
                                          width: 200,
                                          child: Text(
                                            g.title,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ),
                                      ),
                                      DataCell(Text(g.department)),
                                      DataCell(StatusBadge(status: g.status)),
                                      DataCell(Text(DateFormat('dd MMM yyyy').format(g.createdAt))),
                                      DataCell(
                                        TextButton(
                                          onPressed: () {
                                            Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                builder: (_) => AdminGrievanceDetailScreen(grievance: g),
                                              ),
                                            );
                                          },
                                          child: const Text('Review'),
                                        ),
                                      ),
                                    ],
                                  );
                                }).toList(),
                              ),
                            ),
                          ),
                        ),
                      ),
          ),
        ],
      ),
    );
  }
}
