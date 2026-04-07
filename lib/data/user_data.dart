import 'models/user_model.dart';

class UserData {
  // Local storage key (for future implementation)
  // ignore: unused_field
  static const String _key = 'user_data';

  /// Save a UserModel as JSON to local storage.
  static Future<void> saveUser(UserModel user) async {
    
    // For now, this is a placeholder
  }

  /// Load a UserModel from local storage. Returns null if not found.
  static Future<UserModel?> loadUser() async {
    
    return null;
  }

  /// Clear stored user data.
  static Future<void> clearUser() async {
    
  }
}