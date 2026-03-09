import '../models/user_model.dart';

class AuthService {
  // Mock login
  Future<UserModel?> login(String email, String password) async {
    await Future.delayed(const Duration(seconds: 1)); // Simulate network
    if (email.isNotEmpty && password.length >= 6) {
      if (email.toLowerCase() == 'superadmin@college.edu') {
        return UserModel(
          id: 'superadmin_1',
          name: 'Super Admin',
          email: email,
          role: UserRole.superadmin,
        );
      }
      if (email.toLowerCase() == 'admin@college.edu') {
        return UserModel(
          id: 'admin_1',
          name: 'System Administrator',
          email: email,
          role: UserRole.admin,
        );
      }
      return UserModel(
        id: 'user_123',
        name: 'Student Name',
        email: email,
        role: UserRole.student,
      );
    }
    return null;
  }
}
