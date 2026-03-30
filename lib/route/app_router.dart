import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:practise_sample_auth_with_bloc_app/blocs/app_bloc.dart';
import 'package:practise_sample_auth_with_bloc_app/presentations/basic_info_screen.dart';
import 'package:practise_sample_auth_with_bloc_app/presentations/create_pwd_screen.dart';
import 'package:practise_sample_auth_with_bloc_app/presentations/home_screen.dart';
import 'package:practise_sample_auth_with_bloc_app/presentations/login_screen.dart';
import 'package:practise_sample_auth_with_bloc_app/presentations/welcome_screen.dart';
import 'dart:async';


class GoRouterRefreshStream extends ChangeNotifier {
  late final StreamSubscription<dynamic> _subscription;

  GoRouterRefreshStream(Stream<dynamic> stream) {
    _subscription = stream.listen((_) {
      notifyListeners();
    });
  }

  @override
  void dispose() {
    _subscription.cancel();
    super.dispose();
  }
}

class AppRouter {


  static final _rootNavigatorKey = GlobalKey<NavigatorState>();


  static GoRouter router(AppBloc appBloc) => GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: '/',
    refreshListenable: GoRouterRefreshStream(appBloc.stream),
    redirect: (context, state) {
      final appState = context.read<AppBloc>().state;
      final currentLocation = state.uri.path;
      final isLoggedIn = appState.isLoggedIn == true;

      print('Redirect check: isLoggedIn=${appState.isLoggedIn}');
      
      

  // If not logged in and trying to access home, redirect to login
  if (!isLoggedIn && currentLocation == '/home') {
    return '/login';
  }
  // If logged in and not on home, redirect to home
  if (isLoggedIn && currentLocation != '/home') {
    return '/home';
  }
      return null;
    },
    routes: [
      GoRoute(path: '/', builder: (context, state) => const WelcomeScreen()),
      GoRoute(path: '/login', builder: (context, state) => const LoginScreen()),
      GoRoute(path: '/home', builder: (context, state) => const HomeScreen()),
      GoRoute(
        path: '/basic_info',
        builder: (context, state) => const BasicInfoScreen(),
      ),
      GoRoute(
        path: '/create_pwd',
        builder: (context, state) => const CreatePwdScreen(),
      ),
    ],
  );
}
