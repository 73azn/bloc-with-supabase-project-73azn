import 'package:bloc_with_supabase_project_73azn/controllers/bloc/home/home_bloc.dart';
import 'package:bloc_with_supabase_project_73azn/views/add_expenses/add_expenses_screen.dart';
import 'package:bloc_with_supabase_project_73azn/views/auth/auth_screen.dart';
import 'package:bloc_with_supabase_project_73azn/views/home/home_screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

final GoRouter router = GoRouter(
  initialLocation: '/auth',
  routes: [
    ShellRoute(
      builder: (context, state, child) =>
          BlocProvider(create: (context) => HomeBloc(), child: child),
      routes: [GoRoute(path: '/', builder: (context, state) => HomeScreen())],
    ),
    GoRoute(path: '/add', builder: (context, state) => AddExpensesScreen()),
    GoRoute(path: '/auth', builder: (context, state) => const AuthScreen()),
  ],
);
