import 'package:bookia/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:bookia/features/auth/presentation/page/login/login_screen.dart';
import 'package:bookia/features/auth/presentation/page/register/register_screen.dart';
import 'package:bookia/features/main/presentation/page/main_screen.dart';
import 'package:bookia/features/splash/splash_screen.dart';
import 'package:bookia/features/verification/pages/create_new_password.dart';
import 'package:bookia/features/verification/pages/forget_password_screen.dart';
import 'package:bookia/features/verification/pages/otp_verification_screen.dart';
import 'package:bookia/features/verification/pages/passowrd_changed.dart';
import 'package:bookia/features/welcome/welcome_screen.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class Routes {
  static const String splash = '/';
  static const String welcome = '/welcome';
  static const String login = '/login';
  static const String register = '/register';
  static const String main = '/main';
  static const String forgetPassword = '/forgetPassword';
  static const String OtpVerification = '/OtpVerification';
  static const String createNewPassword = '/createNewPassword';
  static const String passowrdChanged = '/passowrdChanged';

  static final routes = GoRouter(
    routes: [
      GoRoute(path: splash, builder: (context, state) => SplashScreen()),
      GoRoute(path: welcome, builder: (context, state) => WelcomeScreen()),
      GoRoute(
        path: login,
        builder: (context, state) => BlocProvider(
          create: (context) => AuthCubit(),
          child: LoginScreen(),
        ),
      ),
      GoRoute(
        path: register,
        builder: (context, state) => BlocProvider(
          create: (context) => AuthCubit(),
          child: RegisterScreen(),
        ),
      ),
      GoRoute(path: main, builder: (context, state) => MainAppScreen()),
      GoRoute(
        path: forgetPassword,
        builder: (context, state) => ForgetPasswordScreen(),
      ),
      GoRoute(
        path: OtpVerification,
        builder: (context, state) => OtpVerificationScreen(),
      ),
      GoRoute(
        path: createNewPassword,
        builder: (context, state) => CreateNewPassword(),
      ),
      GoRoute(
        path: passowrdChanged,
        builder: (context, state) => PassowrdChanged(),
      ),
    ],
  );
}
