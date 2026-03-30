import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:practise_sample_auth_with_bloc_app/blocs/app_bloc.dart';
import 'package:practise_sample_auth_with_bloc_app/blocs/app_event.dart';
import 'package:practise_sample_auth_with_bloc_app/blocs/app_state.dart';
import 'package:practise_sample_auth_with_bloc_app/core/utils/snackbar_util.dart';
import 'package:practise_sample_auth_with_bloc_app/core/widgets/app_button.dart';
import 'package:practise_sample_auth_with_bloc_app/core/widgets/basic_text_field.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  bool get isFormComplete =>
      emailController.text.isNotEmpty && passwordController.text.isNotEmpty;

  //dispose
  @override
  void dispose() {
    passwordController.dispose();
    emailController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    emailController.addListener(() => setState(() {}));
    passwordController.addListener(() => setState(() {}));
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AppBloc, AppState>(
      listener: (context, state) {
       if (state.loginSubmissionErrors?.requestError != null) {
          SnackbarUtil.showSnackbar(
            context,
            state.loginSubmissionErrors!.requestError!,
          );
        }
      },
      builder: (context, state) {
        return Scaffold(
          appBar: AppBar(title: Text('Login Screen')),
          bottomNavigationBar: Container(
            padding: const EdgeInsets.all(16.0),
            child: AppButton(
              isLoading: state.isLoading ?? false,
              isDisabled: !isFormComplete,
              onPressed: () {
                context.read<AppBloc>().add(
                  SubmitLoginEvent(
                    email: emailController.text.trim(),
                    password: passwordController.text.trim(),
                  ),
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
                    Text('Use this screen to log in to your account.'),
                    BasicTextField(
                      controller: emailController,
                      hintText: 'Email',
                    ),
                    BasicTextField(
                      controller: passwordController,
                      hintText: 'Password',
                      isPassword: true,
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
