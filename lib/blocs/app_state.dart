import 'package:equatable/equatable.dart';

class AppState extends Equatable {
  //states
  final bool? isLoggedIn;
  final BasicInfoDetails? basicInfoDetails;
  final BasicInfoErrors? basicInfoErrors;
  final bool? basicInfoSubmitted;
  final bool? passwordSubmitted;
  final bool? loginDetailsSubmitted;
  final String? password;
  final bool? isLoading;
  final String? registeredUserId;
  final LoginSubmissionErrors? loginSubmissionErrors;
  final PasswordSubmissionErrors? passwordSubmissionErrors;

  //copy with
  AppState copyWith({
    bool? isLoggedIn,
    BasicInfoDetails? basicInfoDetails,
    String? password,
    BasicInfoErrors? basicInfoErrors,
    bool? basicInfoSubmitted,
    bool? passwordSubmitted,
    bool? loginDetailsSubmitted,
    bool? isLoading,
    String? registeredUserId,
    LoginSubmissionErrors? loginSubmissionErrors,
    PasswordSubmissionErrors? passwordSubmissionErrors,
  }) {
    return AppState(
      isLoggedIn: isLoggedIn ?? this.isLoggedIn,
      basicInfoDetails: basicInfoDetails ?? this.basicInfoDetails,
      password: password ?? this.password,
      basicInfoErrors: basicInfoErrors ?? this.basicInfoErrors,
      basicInfoSubmitted: basicInfoSubmitted ?? this.basicInfoSubmitted,
      passwordSubmitted: passwordSubmitted ?? this.passwordSubmitted,
      loginDetailsSubmitted:
          loginDetailsSubmitted ?? this.loginDetailsSubmitted,
      isLoading: isLoading ?? this.isLoading,
      registeredUserId: registeredUserId ?? this.registeredUserId,
      loginSubmissionErrors:
          loginSubmissionErrors ?? this.loginSubmissionErrors,
      passwordSubmissionErrors:
          passwordSubmissionErrors ?? this.passwordSubmissionErrors,
    );
  }

  const AppState({
    this.isLoggedIn = false,
    this.basicInfoDetails,
    this.password,
    this.basicInfoErrors,
    this.basicInfoSubmitted,
    this.passwordSubmitted,
    this.loginDetailsSubmitted,
    this.isLoading,
    this.registeredUserId,
    this.loginSubmissionErrors,
    this.passwordSubmissionErrors,
  });

  @override
  List<Object?> get props => [
    isLoggedIn,
    basicInfoDetails,
    password,
    basicInfoErrors,
    basicInfoSubmitted,
    passwordSubmitted,
    loginDetailsSubmitted,
    isLoading,
    registeredUserId,
    loginSubmissionErrors,
    passwordSubmissionErrors,
  ];
}

class BasicInfoDetails extends Equatable {
  final String firstName;
  final String lastName;
  final DateTime dateOfBirth;
  final String email;
  final String gender;

  const BasicInfoDetails({
    required this.firstName,
    required this.lastName,
    required this.dateOfBirth,
    required this.email,
    required this.gender,
  });

  Map<String, dynamic> toJson() {
    return {
      'firstName': firstName,
      'lastName': lastName,
      'dateOfBirth': dateOfBirth.toIso8601String(),
      'email': email,
      'gender': gender,
    };
  }

  @override
  List<Object?> get props => [firstName, lastName, dateOfBirth, email, gender];
}

class BasicInfoErrors extends Equatable {
  final String? dateOfBirthError;
  final String? emailError;
  final String? requestError;
  // add more fields as needed

  const BasicInfoErrors({
    this.dateOfBirthError,
    this.emailError,
    this.requestError,
  });

  @override
  List<Object?> get props => [dateOfBirthError, emailError, requestError];
}

class LoginSubmissionErrors extends Equatable {
  final String? emailError;
  final String? passwordError;
  final String? requestError;

  const LoginSubmissionErrors({
    this.emailError,
    this.passwordError,
    this.requestError,
  });

  @override
  List<Object?> get props => [emailError, passwordError, requestError];
}

class PasswordSubmissionErrors extends Equatable {
  final String? passwordError;
  final String? requestError;

  const PasswordSubmissionErrors({this.passwordError, this.requestError});

  @override
  List<Object?> get props => [passwordError, requestError];
}
