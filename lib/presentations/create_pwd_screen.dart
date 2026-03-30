import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:practise_sample_auth_with_bloc_app/blocs/app_bloc.dart';
import 'package:practise_sample_auth_with_bloc_app/blocs/app_event.dart';
import 'package:practise_sample_auth_with_bloc_app/blocs/app_state.dart';
import 'package:practise_sample_auth_with_bloc_app/core/utils/validation.dart';
import 'package:practise_sample_auth_with_bloc_app/core/widgets/app_button.dart';
import 'package:practise_sample_auth_with_bloc_app/core/widgets/basic_text_field.dart';
import 'package:practise_sample_auth_with_bloc_app/presentations/widgets/password_validation_checker.dart';

class CreatePwdScreen extends StatefulWidget {
  const CreatePwdScreen({super.key});

  @override
  State<CreatePwdScreen> createState() => _CreatePwdScreenState();
}

class _CreatePwdScreenState extends State<CreatePwdScreen> {
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();

  bool get isFormComplete =>
      passwordController.text.isNotEmpty &&
      confirmPasswordController.text.isNotEmpty && 
      passwordController.text == confirmPasswordController.text && 
      passwordController.text.length >= 8 &&
      Validation.containsNumber(passwordController.text) &&
      Validation.containsAlphabet(passwordController.text);

  //dispose
  @override
  void dispose() {
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    passwordController.addListener(() => setState(() {}));
    confirmPasswordController.addListener(() => setState(() {}));
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AppBloc, AppState>(
      builder: (context, state) {
        return Scaffold(
          appBar: AppBar(title: Text('Create Password Screen')),
          bottomNavigationBar: Container(
            padding: const EdgeInsets.all(16.0),
            child: AppButton(
              isLoading: state.isLoading ?? false,
              isDisabled: !isFormComplete,
              onPressed: () {
                context.read<AppBloc>().add(
                  SubmitPasswordEvent(password: passwordController.text),
                );
              },
              text: 'Submit',
            ),
          ),
          body: SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 16.0,
                  children: [
                    Text(
                      'Use this screen to create a password for your account.',
                    ),
                    BasicTextField(
                      initialValue: state.password,
                      controller: passwordController,
                      hintText: 'Password',
                      isPassword: true,
                    ),
                    BasicTextField(
                      initialValue: state.password,
                      controller: confirmPasswordController,
                      hintText: 'Confirm Password',
                      isPassword: true,
                    ),
                    const SizedBox(height: 16.0),
                    PasswordValidationChecker(
                      isValid:
                          passwordController.text.isNotEmpty &&
                          passwordController.text ==
                              confirmPasswordController.text,
                      validationText: 'Passwords must match',
                    ),

                    PasswordValidationChecker(
                      isValid: passwordController.text.length >= 8,
                      validationText:
                          'Password must be at least 8 characters long',
                    ),

                    PasswordValidationChecker(
                      validationText: 'Password must contain at least a number',
                      isValid: Validation.containsNumber(
                        passwordController.text,
                      ),
                    ),

                    PasswordValidationChecker(
                      validationText: 'Password must contain at least a letter',
                      isValid: Validation.containsAlphabet(
                        passwordController.text,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
      listener: (context, state) {
        if (state.passwordSubmitted == true) {
          context.push('/login');
        }
        else if(state.passwordSubmissionErrors?.requestError != null) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.passwordSubmissionErrors!.requestError!)),
          );
        }
      },
    );
  }
}
