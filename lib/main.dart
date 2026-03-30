import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:practise_sample_auth_with_bloc_app/blocs/app_bloc.dart';
import 'package:practise_sample_auth_with_bloc_app/route/app_router.dart';
import 'package:practise_sample_auth_with_bloc_app/utils/shared_preference_helper.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await SharedPreferenceHelper.init();
  runApp(BlocProvider(create: (_) => AppBloc(), child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Practise Sample Auth With Bloc App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      routerConfig: AppRouter.router(context.read<AppBloc>()),
      debugShowCheckedModeBanner: false,
    );
  }
}
