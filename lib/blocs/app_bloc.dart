import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:practise_sample_auth_with_bloc_app/blocs/app_event.dart';
import 'package:practise_sample_auth_with_bloc_app/blocs/app_state.dart';
import 'package:practise_sample_auth_with_bloc_app/constants/preference_keys.dart';
import 'package:practise_sample_auth_with_bloc_app/core/service/firebase_service.dart';
import 'package:practise_sample_auth_with_bloc_app/core/utils/validation.dart';
import 'package:practise_sample_auth_with_bloc_app/repository/auth_repository.dart';
import 'package:practise_sample_auth_with_bloc_app/utils/shared_preference_helper.dart';

final FirebaseService firebaseService = FirebaseService();
final authRepository = AuthRepository(firebaseService);

class AppBloc extends Bloc<AppEvent, AppState> {


  //intial state
  AppBloc() : super(
    AppState(
    isLoggedIn: _getLoggedInState(),
  )) {
    //event handlers

    //loggin user
    on<LoggedIn>((event, emit) {
      emit(state.copyWith(isLoggedIn: true));
      SharedPreferenceHelper.setBool(PreferenceKeys.isLoggedIn, true);
    });

    //logging out user
    on<LoggedOut>((event, emit) {
      emit(state.copyWith(isLoggedIn: false));
      SharedPreferenceHelper.setBool(PreferenceKeys.isLoggedIn, false);
    });

    //submit login credentials
    on<SubmitLoginEvent>((event, emit) async {
      emit(
        state.copyWith(
          isLoading: true,
          loginDetailsSubmitted: false,
          loginSubmissionErrors: LoginSubmissionErrors(
              requestError: null,
            ),
        ),
      );

      try {
        final userId = await authRepository.loginUser(
          event.email,
          event.password,
        );

        emit(
          state.copyWith(
            isLoggedIn: true,
            loginDetailsSubmitted: true,
            registeredUserId: userId,
          ),
        );
        SharedPreferenceHelper.setBool(PreferenceKeys.isLoggedIn, true);
      } catch (error) {
        emit(
          state.copyWith(
            isLoggedIn: false,
            loginDetailsSubmitted: false,
            loginSubmissionErrors: LoginSubmissionErrors(
              requestError: error.toString(),
            ),
          ),
        );
      } finally {
        emit(state.copyWith(isLoading: false));
      }

    });

    on<SubmitBasicInfo>((event, emit) async {
      // 1. Reset the flag to force a state change
      emit(state.copyWith(basicInfoSubmitted: false));

      emit(state.copyWith(isLoading: true));

      String? dateError;
      String? emailError;

      //ensure date of birth > 18 years
      if (!Validation.isAbove18Years(event.basicInfoDetails.dateOfBirth)) {
        dateError = 'You must be above 18 years old';
      }

      //validate email
      if (!Validation.isValidEmail(event.basicInfoDetails.email)) {
        emailError = 'Please enter a valid email';
      }

      if (dateError != null || emailError != null) {
        //emit error state
        emit(
          state.copyWith(
            basicInfoErrors: BasicInfoErrors(
              dateOfBirthError: dateError,
              emailError: emailError,
            ),
          ),
        );
        return;
      }

      try {
        final userId = await authRepository.registerBasicInfo(
          event.basicInfoDetails,
        );

        //update the state with the registered user ID
      emit(state.copyWith(registeredUserId: userId));

          //update the state with the basic info details
      emit(state.copyWith(basicInfoDetails: event.basicInfoDetails));

      //update the state to indicate that basic info has been submitted successfully
      emit(state.copyWith(basicInfoSubmitted: true));


      } catch (error) {
        //emit error state
        emit(
          state.copyWith(
            basicInfoErrors: BasicInfoErrors(requestError: error.toString()),
          ),
        );
        return;
      } finally {
        emit(state.copyWith(isLoading: false));
      }

    
    });

    on<SubmitPasswordEvent>((event, emit) async {
      //reset the flag to force a state change
      emit(state.copyWith(passwordSubmitted: false));
      emit(state.copyWith(isLoading: true));

      if (state.registeredUserId == null) {
        emit(
          state.copyWith(
            passwordSubmissionErrors: PasswordSubmissionErrors(
              requestError:
                  'User ID is missing. Please complete the previous step.',
            ),
          ),
        );
        return;
      }

      try {
        //update password in firebase
        await authRepository.updatePassword(
          state.registeredUserId!,
          event.password,
        );

         emit(state.copyWith(password: event.password));

         //update the state to indicate that password has been submitted successfully
         emit(state.copyWith(passwordSubmitted: true));

      } catch (e) {
        //emit error state
        emit(
          state.copyWith(
            passwordSubmissionErrors: PasswordSubmissionErrors(
              requestError: e.toString(),
            ),
          ),
        );
        return;
      } finally {
        emit(state.copyWith(isLoading: false));
      }

     
    });
  }

  //get loggin state from local storage
  static bool _getLoggedInState() => SharedPreferenceHelper.getBool(PreferenceKeys.isLoggedIn);
    //for demonstration, we return false. In a real app, you would check local storage or secure storage.
  
}
