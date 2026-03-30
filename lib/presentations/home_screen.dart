import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:practise_sample_auth_with_bloc_app/blocs/app_bloc.dart';
import 'package:practise_sample_auth_with_bloc_app/blocs/app_event.dart';
import 'package:practise_sample_auth_with_bloc_app/core/widgets/app_button.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Home Screen')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 16.0,
              children: [
                AppButton(
                  onPressed: () {
                    context.read<AppBloc>().add(LoggedOut());
                  },
                  text: 'Log out',
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
