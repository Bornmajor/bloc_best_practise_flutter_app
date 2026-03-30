import 'package:dio/dio.dart';
import 'package:flutter/widgets.dart';


class FirebaseService {
  //create instance dio for making http requests
  final Dio _dio = Dio();
  final String _baseUrl =
      'https://practisesampleauthwithblocapp-default-rtdb.firebaseio.com/';

  
  /// Create a new user in Firebase Realtime Database.
  ///
  /// The [userData] map must contain the required fields for creating a new user.
  ///
  /// Returns the generated user ID if the operation is successful.
  ///
  /// Throws a [DioException] if the operation fails due to a Dio-specific error.
  ///
  /// Throws a [String] if the operation fails due to an unexpected error.
  Future<String?> createUserBasicInfo(Map<String, dynamic> userData) async {
    try {
      final response = await _dio.post('$_baseUrl/users.json', data: userData);
      return response.data['name']; // Return the generated user ID
    } on DioException catch (e) {
      // Handle Dio-specific errors
      final errorMessage = _handleDioError(e);
      throw errorMessage;
    } catch (e) {
      throw 'An unexpected error occurred: $e';
    }
  }

  /// Update the password of a user in Firebase Realtime Database.
  ///
  /// The [userId] parameter is the ID of the user to update.
  ///
  /// The [newPassword] parameter is the new password of the user.
  ///
  /// Returns [void] if the operation is successful.
  ///
  /// Throws a [DioException] if the operation fails due to a Dio-specific error.
  ///
  /// Throws a [String] if the operation fails due to an unexpected error.
  Future updatePassword(String userId, String newPassword) async {
    try {
      await _dio.patch('$_baseUrl/users/$userId.json', data: {'password': newPassword});
    } on DioException catch (e) {
      final errorMessage = _handleDioError(e);
      throw errorMessage;
    } catch (e) {
      throw 'An unexpected error occurred: $e';
    }
  }

  Future loginUser(String email, String password) async {
    try {
      final response = await _dio.get('$_baseUrl/users.json');
      final users = response.data as Map<String, dynamic>;

      // Find the user with the matching email and password
      final userEntry = users.entries.firstWhere(
        (entry) =>
            entry.value['email'] == email && entry.value['password'] == password,
        orElse: () {
          debugPrint('Invalid email or password');
          throw 'Invalid email or password.';
        },
      );

      return userEntry.key; // Return the user ID
    } on DioException catch (e) {
      final errorMessage = _handleDioError(e);
      throw errorMessage;
    } catch (e) {
      throw 'An unexpected error occurred: $e';
    }
  }

  


/// Handle Dio-specific errors and return a human-readable error message.
///
/// This function takes a DioException as an argument and returns a string containing an error message.
///
/// The error message returned by this function is based on the type of the DioException.
///
/// The error messages are as follows:
/// - Connection timed out: 'Connection timed out. Please check your internet and try again.'
/// - Server error: 'Server error ($statusCode). Please try again later.'
/// - Request to the server was cancelled: 'Request to the server was cancelled.'
/// - No internet connection: 'No internet connection. Please connect to a network.'
/// - Internal security error (Bad Certificate): 'Internal security error (Bad Certificate).'
/// - Unknown error: 'Something went wrong. Please try again.'
  String _handleDioError(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return 'Connection timed out. Please check your internet and try again.';
      case DioExceptionType.badResponse:
        // You can extract specific Firebase error messages here if needed
        final statusCode = e.response?.statusCode;
        return 'Server error ($statusCode). Please try again later.';
      case DioExceptionType.cancel:
        return 'Request to the server was cancelled.';
      case DioExceptionType.connectionError:
        return 'No internet connection. Please connect to a network.';
      case DioExceptionType.badCertificate:
        return 'Internal security error (Bad Certificate).';
      case DioExceptionType.unknown:
      default:
        return 'Something went wrong. Please try again.';
    }
  }
}
