import 'package:bloc/bloc.dart';
import 'package:bloc_with_supabase_project_73azn/common/utils/snackbar.dart';
import 'package:flutter/cupertino.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:meta/meta.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();

  AuthBloc() : super(AuthInitial()) {
    on<AuthEvent>((event, emit) {});

    on<AuthSignUpEvent>((event, emit) {
      try {
        if (passwordController.text != confirmPasswordController.text) {
          throw (FormatException("the passwords needs to be matching"));
        }
        signup(emailController.text, passwordController.text, event.context);
      } on FormatException catch (e) {
        callToast(
          event.context,
          e.message,
          color: CupertinoColors.systemRed,
          icon: CupertinoIcons.xmark_octagon_fill,
        );
      } catch (e) {
        // TODO
      }
    });
    on<AuthLoginEvent>((event, emit) {
      login(emailController.text, passwordController.text, event.context);
    });
  }
}

login(String email, String password, BuildContext context) async {
  try {
    final AuthResponse res = await Supabase.instance.client.auth
        .signInWithPassword(email: email, password: password);
    final Session? session = res.session;
    final User? user = res.user;

    if (user == null || session == null) throw (FormatException("err"));
    GetIt.I.registerSingleton<Session>(session);
    GetIt.I.registerSingleton<User>(user);
    context.push('/');
  } on AuthApiException catch (e) {
    callToast(
      context,
      e.message,
      color: CupertinoColors.systemRed,
      icon: CupertinoIcons.xmark_octagon_fill,
    );
  } on Exception catch (e) {
    callToast(
      context,
      e.toString(),
      color: CupertinoColors.systemRed,
      icon: CupertinoIcons.xmark_octagon_fill,
    );
  } catch (e) {
    callToast(
      context,
      e.toString(),
      color: CupertinoColors.systemRed,
      icon: CupertinoIcons.xmark_octagon_fill,
    );
  }
}

signup(String email, String password, BuildContext context) async {
  try {
    final AuthResponse res = await Supabase.instance.client.auth.signUp(
      email: email,
      password: password,
    );
  } on AuthApiException catch (e) {
    callToast(
      context,
      e.message,
      color: CupertinoColors.systemRed,
      icon: CupertinoIcons.xmark_octagon_fill,
    );
  } catch (e) {
    callToast(
      context,
      e.toString(),
      color: CupertinoColors.systemRed,
      icon: CupertinoIcons.xmark_octagon_fill,
    );
  }
}
