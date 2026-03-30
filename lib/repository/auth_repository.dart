import 'package:practise_sample_auth_with_bloc_app/blocs/app_state.dart';
import 'package:practise_sample_auth_with_bloc_app/core/service/firebase_service.dart';

class AuthRepository {
  AuthRepository(this._firebaseService);

  final FirebaseService _firebaseService;

  /// Create a new user
  Future<String?> registerBasicInfo(BasicInfoDetails basicInfoDetails) async {
    try {
      final data = basicInfoDetails.toJson();
      final userId = await _firebaseService.createUserBasicInfo(data);
      return userId;
    } catch (errorMessage) {
      throw errorMessage;
    }
  }

  /// Update user password
  Future updatePassword(String userId, String newPassword) async {
    try {
      await _firebaseService.updatePassword(userId, newPassword);
    } catch (errorMessage) {
      throw errorMessage;
    }
  }

  /// Login user with email and password
  Future loginUser(String email, String password) async {
    try {
      await _firebaseService.loginUser(email, password);
    } catch (errorMessage) {
      throw errorMessage;
    }
  }
}
