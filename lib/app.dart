import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'core/theme/app_theme.dart';
import 'features/auth/data/repositories/auth_repository_impl.dart';
import 'features/auth/domain/usecases/login_usecase.dart';
import 'features/auth/presentation/bloc/auth_bloc.dart';
import 'features/auth/presentation/screens/login_screen.dart';

class HuntayApp extends StatelessWidget {
  const HuntayApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Huntay',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: BlocProvider(
        create: (_) => AuthBloc(
          loginUsecase: LoginUsecase(AuthRepositoryImpl()),
        ),
        child: const LoginScreen(),
      ),
    );
  }
}
