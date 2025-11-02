import 'package:bloc_with_supabase_project_73azn/controllers/bloc/auth/auth_bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SignupView extends StatelessWidget {
  const SignupView({super.key});

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<AuthBloc>();
    return CupertinoFormSection(
      margin: EdgeInsetsGeometry.all(16),
      footer: Center(
        child: CupertinoButton(
          child: Text("Sign-up"),
          onPressed: () {
            bloc.add(AuthSignUpEvent(context));
          },
        ),
      ),
      children: [
        CupertinoTextField(
          controller: bloc.emailController,
          placeholder: "Email",
          padding: EdgeInsetsGeometry.symmetric(horizontal: 16, vertical: 8),
          suffix: Icon(CupertinoIcons.mail_solid),
        ),
        CupertinoTextField(
          controller: bloc.passwordController,
          padding: EdgeInsetsGeometry.symmetric(horizontal: 16, vertical: 8),
          suffix: Icon(CupertinoIcons.eye),
          placeholder: "Password",
          obscureText: true,
        ),
        CupertinoTextField(
          controller: bloc.confirmPasswordController,
          padding: EdgeInsetsGeometry.symmetric(horizontal: 16, vertical: 8),
          suffix: Icon(CupertinoIcons.eye),
          placeholder: "Confirm password",
          obscureText: true,
        ),
      ],
    );
  }
}
