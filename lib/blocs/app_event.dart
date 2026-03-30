import 'package:practise_sample_auth_with_bloc_app/blocs/app_state.dart';

abstract class AppEvent {}

//events
class SubmitBasicInfo extends AppEvent{
  final BasicInfoDetails basicInfoDetails;

  SubmitBasicInfo({
    required this.basicInfoDetails 
  });
}

class SubmitPasswordEvent extends AppEvent{
  final String password;
  
  SubmitPasswordEvent({
    required this.password
  });
} 

class LoggedIn extends AppEvent{}

class LoggedOut extends AppEvent{}

class SubmitLoginEvent extends AppEvent{
  final String email;
  final String password;

  SubmitLoginEvent({
    required this.email,
    required this.password,
  });
}