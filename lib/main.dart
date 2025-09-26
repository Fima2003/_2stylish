import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import 'cubit/onboarding/onboarding_cubit.dart';
import 'cubit/auth/auth_session_cubit.dart';
import 'cubit/set_up/set_up_cubit.dart';
import 'cubit/sign_in/sign_in_cubit.dart';
import 'cubit/sign_up/sign_up_cubit.dart';
import 'services/auth_service.dart';
import 'screens/auth/signin_screen.dart';
import 'screens/auth/signup_screen.dart';
import 'screens/auth/set_up_account_screen.dart';
import 'constants/app_styles.dart';
import 'firebase_options.dart';
import 'screens/onboarding/onboarding_screen.dart';
import 'screens/test_completed_screen.dart';
import 'services/onboarding_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final start = DateTime.now();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  final auth = AuthService();
  await auth.init();
  final dataSource = OnBoardingService();
  final completed = await dataSource.isOnBoardingCompleted();

  String initialRoute;
  if (!completed) {
    initialRoute = '/onboarding';
  } else if (auth.currentUser != null) {
    String? text;
    try {
      final profile = await auth.fetchProfile(auth.currentUser!.uid);
      text = profile == null ? null : (profile['text'] as String?);
    } catch (_) {
      text = auth.cachedText;
    }
    initialRoute = (text != null && text.trim().isNotEmpty)
        ? '/test_completed'
        : '/set_up_account';
  } else {
    initialRoute = '/signin';
  }
  final elapsed = DateTime.now().difference(start);
  final waitDuration = Duration(seconds: 3) - elapsed;
  await initialization(waitDuration.isNegative ? Duration.zero : waitDuration);
  runApp(MyApp(onBoardingCompleted: completed, initialRoute: initialRoute));
}

Future initialization(Duration duration) async {
  await Future.delayed(duration);
}

class MyApp extends StatefulWidget {
  final bool onBoardingCompleted;
  final String initialRoute;
  const MyApp({
    super.key,
    required this.onBoardingCompleted,
    required this.initialRoute,
  });

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  late final GoRouter _router;

  @override
  void initState() {
    super.initState();
    _router = GoRouter(
      initialLocation: widget.initialRoute,
      routes: [
        GoRoute(
          path: '/onboarding',
          builder: (context, state) => const OnBoardingScreen(),
        ),
        GoRoute(
          path: '/signin',
          builder: (context, state) => BlocProvider(
            create: (context) => SignInCubit(),
            child: SigninScreen(),
          ),
        ),
        GoRoute(
          path: '/signup',
          builder: (context, state) => BlocProvider(
            create: (context) => SignUpCubit(),
            child: SignupScreen(),
          ),
        ),
        GoRoute(
          path: '/set_up_account',
          builder: (context, state) => BlocProvider(
            create: (context) => SetupCubit(),
            child: const SetUpAccountScreen(),
          ),
        ),
        GoRoute(
          path: '/test_completed',
          builder: (context, state) => const TestCompleted(),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => OnBoardingCubit()),
        BlocProvider(create: (_) => AuthSessionCubit()),
      ],
      child: MaterialApp.router(
        routerConfig: _router,
        title: 'Stylish App',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primary),
          useMaterial3: true,
          scaffoldBackgroundColor: AppColors.background,
        ),
      ),
    );
  }
}
