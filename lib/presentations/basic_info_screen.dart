import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:practise_sample_auth_with_bloc_app/blocs/app_bloc.dart';
import 'package:practise_sample_auth_with_bloc_app/blocs/app_event.dart';
import 'package:practise_sample_auth_with_bloc_app/blocs/app_state.dart';
import 'package:practise_sample_auth_with_bloc_app/core/widgets/app_button.dart';
import 'package:practise_sample_auth_with_bloc_app/core/widgets/app_date_picker.dart';
import 'package:practise_sample_auth_with_bloc_app/core/widgets/basic_text_field.dart';
import 'package:practise_sample_auth_with_bloc_app/core/widgets/generic_dropdown_picker.dart';

class BasicInfoScreen extends StatefulWidget {
  const BasicInfoScreen({super.key});

  @override
  State<BasicInfoScreen> createState() => _BasicInfoScreenState();
}

class _BasicInfoScreenState extends State<BasicInfoScreen> {
  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController lastNameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  DateTime? dateOfBirth;
  String? selectedGender;

  //error message
  String? dateError;

  //getter
  BasicInfoDetails? get basicInfoDetails {
    if (dateOfBirth == null ||
        selectedGender == null ||
        firstNameController.text.isEmpty ||
        lastNameController.text.isEmpty ||
        emailController.text.isEmpty 
        ) {
      return null;
    }

    return BasicInfoDetails(
      firstName: firstNameController.text,
      lastName: lastNameController.text,
      dateOfBirth: dateOfBirth!,
      email: emailController.text,
      gender: selectedGender!,
    );
  }

  //Date callback with validation
  void onDateChange(DateTime? date) {
    //check if user is above 18 years old
    final currentDate = DateTime.now();
    final age = currentDate.year - date!.year;
    if (age < 18 ||
        (age == 18 && currentDate.month < date.month) ||
        (age == 18 &&
            currentDate.month == date.month &&
            currentDate.day < date.day)) {
      //show error
      setState(() {
        dateError = 'You must be at least 18 years old';
      });
      return;
    }

    setState(() {
      dateOfBirth = date;
      dateError = null;
    });
  }

  //dispose
  @override
  void dispose() {
    firstNameController.dispose();
    lastNameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AppBloc, AppState>(
      listener: (context, state) => {
          if(state.basicInfoSubmitted == true) {
              context.push('/create_pwd')
          }

          //show error if submission failed
          else if(state.basicInfoErrors?.requestError != null) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.basicInfoErrors!.requestError!)),
            )
          }
      },
      builder: (context, state) => Scaffold(
        appBar: AppBar(title: Text('Basic Info Screen')),
        bottomNavigationBar: Container(
          padding: const EdgeInsets.all(16.0),
          child: AppButton(
            isLoading: state.isLoading ?? false,
            isDisabled: basicInfoDetails == null,
            onPressed: () {
              context.read<AppBloc>().add(
                SubmitBasicInfo(basicInfoDetails: basicInfoDetails!),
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
                    'Use this screen to collect basic information from the user during the sign-up process.',
                  ),
                  BasicTextField(
                    initialValue: state.basicInfoDetails?.email,
                    controller: emailController,
                    hintText: 'Email',
                    errorText: state.basicInfoErrors?.emailError,
                  ),
                  BasicTextField(
                    initialValue: state.basicInfoDetails?.firstName,
                    controller: firstNameController,
                    hintText: 'First name',
                  ),
                  BasicTextField(
                    initialValue: state.basicInfoDetails?.lastName,
                    controller: lastNameController,
                    hintText: 'Last name',
                  ),
                  AppDatePicker(
                    initialValue: state.basicInfoDetails?.dateOfBirth,
                    label: 'Date of Birth',
                    onChanged: onDateChange,
                    errorText: dateError,
                  ),
                  GenericDropdownPicker(
                    options: ['Male', 'Female', 'Other'],
                    label: 'Select gender',
                    initialValue: state.basicInfoDetails?.gender,
                    onChanged: (selected) {
                      setState(() {
                        selectedGender = selected;
                      });
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
