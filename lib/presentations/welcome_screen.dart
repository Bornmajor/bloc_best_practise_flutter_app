import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:practise_sample_auth_with_bloc_app/core/widgets/app_button.dart';

class WelcomeScreen extends StatelessWidget{
  const WelcomeScreen({super.key});
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          spacing: 16.0,
          children: [
           Text(
           'Welcome to our app',
           style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
           ),
           Text(
           'Please log in or sign up to continue',
           style: TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 40.0),
           AppButton(
           onPressed: () {
            context.push('/login');
           }, 
           text: 'Log in'
           ),
            AppButton(
           onPressed: () {
            context.push('/basic_info');
           }, 
           text: 'Sign up'
           )
          ]
        ),
      ),
      ) 
    );
  }
}