import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/grievance_model.dart';
import '../providers/auth_provider.dart';
import '../providers/grievance_provider.dart';
import '../widgets/grievance_card.dart';
import '../utils/app_colors.dart';
import 'create_grievance_screen.dart';
import 'grievance_detail_screen.dart';
import 'grievance_list_screen.dart';
import 'my_complaints_screen.dart';
import 'login_screen.dart';

class StudentDashboard extends StatefulWidget {
  const StudentDashboard({super.key});

  @override
  State<StudentDashboard> createState() => _StudentDashboardState();
}

class _StudentDashboardState extends State<StudentDashboard> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<GrievanceProvider>().fetchGrievances();
    });
  }

  String _getGreeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) {
      return 'Good morning';
    } else if (hour < 17) {
      return 'Good afternoon';
    } else {
      return 'Good evening';
    }
  }

  Widget _buildCategoryCard(String title, int count, IconData icon, Color color, VoidCallback onTap) {
    return Card(
      color: AppColors.card,
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: color, size: 28),
              ),
              const Spacer(),
              Text(
                count.toString(),
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: AppColors.text,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: AppColors.secondaryText,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final user = context.watch<AuthProvider>().user;
    final grievanceProvider = context.watch<GrievanceProvider>();
    final allGrievances = grievanceProvider.grievances;

    final pending = allGrievances.where((g) => g.status == GrievanceStatus.pending).toList();
    final underVerification = allGrievances.where((g) => g.status == GrievanceStatus.underVerification).toList();
    final inProgress = allGrievances.where((g) => g.status == GrievanceStatus.inProgress).toList();
    // Assuming the list is generally sorted by most recent first based on creation date:
    final completed = allGrievances.where((g) => g.status == GrievanceStatus.completed).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Dashboard',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.history),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const MyComplaintsScreen()),
              );
            },
            tooltip: 'My Complaints',
          ),
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              context.read<AuthProvider>().logout();
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const LoginScreen()),
              );
            },
          ),
        ],
      ),
      body: grievanceProvider.isLoading && grievanceProvider.grievances.isEmpty
          ? const Center(child: CircularProgressIndicator())
          : RefreshIndicator(
              onRefresh: grievanceProvider.fetchGrievances,
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  Text(
                    '${_getGreeting()}, ${user?.name ?? 'Abiram'}.',
                    style: const TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: AppColors.primary,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Here is the status of your grievances.',
                    style: TextStyle(
                      fontSize: 16,
                      color: AppColors.secondaryText,
                    ),
                  ),
                  const SizedBox(height: 16),
                  
                  GridView.count(
                    crossAxisCount: 2,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    childAspectRatio: 1.1,
                    children: [
                      _buildCategoryCard(
                        'Pending Requests',
                        pending.length,
                        Icons.access_time_rounded,
                        Colors.orange,
                        () => Navigator.push(context, MaterialPageRoute(builder: (_) => GrievanceListScreen(title: 'Pending Requests', grievances: pending))),
                      ),
                      _buildCategoryCard(
                        'Under Verification',
                        underVerification.length,
                        Icons.verified_user_outlined,
                        Colors.blue,
                        () => Navigator.push(context, MaterialPageRoute(builder: (_) => GrievanceListScreen(title: 'Under Verification', grievances: underVerification))),
                      ),
                      _buildCategoryCard(
                        'Work in Progress',
                        inProgress.length,
                        Icons.engineering_outlined,
                        Colors.purple,
                        () => Navigator.push(context, MaterialPageRoute(builder: (_) => GrievanceListScreen(title: 'Work in Progress', grievances: inProgress))),
                      ),
                      _buildCategoryCard(
                        'Completed',
                        completed.length,
                        Icons.check_circle_outline,
                        Colors.green,
                        () => Navigator.push(context, MaterialPageRoute(builder: (_) => GrievanceListScreen(title: 'Completed', grievances: completed))),
                      ),
                    ],
                  ),

                  const SizedBox(height: 32),
                  InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const MyComplaintsScreen()),
                      );
                    },
                    borderRadius: BorderRadius.circular(12),
                    child: Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                         color: AppColors.card,
                         borderRadius: BorderRadius.circular(12),
                         border: Border.all(color: AppColors.primary.withValues(alpha: 0.1)),
                         boxShadow: [
                           BoxShadow(
                             color: Colors.black.withValues(alpha: 0.05),
                             blurRadius: 10,
                             offset: const Offset(0, 4),
                           ),
                         ],
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: AppColors.primary.withValues(alpha: 0.1),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: const Icon(Icons.archive_outlined, color: AppColors.primary),
                              ),
                              const SizedBox(width: 16),
                              const Text(
                                'Completed History',
                                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.primary),
                              ),
                            ],
                          ),
                          const Icon(Icons.arrow_forward_ios, size: 16, color: AppColors.primary),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 80), // Padding for Floating Action Button
                ],
              ),
            ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const CreateGrievanceScreen()),
          );
        },
        backgroundColor: AppColors.primary,
        icon: const Icon(Icons.add, color: Colors.white),
        label: const Text(
          'Create New',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
