import 'package:flutter/cupertino.dart';
import 'package:cupertino_icons/cupertino_icons.dart';

class LoginView extends StatelessWidget {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoFormSection(
      margin: EdgeInsetsGeometry.all(16),
      footer: Center(
        child: CupertinoButton(child: Text("Sign in"), onPressed: () {}),
      ),
      children: [
        CupertinoTextField(
          placeholder: "email",
          padding: EdgeInsetsGeometry.symmetric(horizontal: 16, vertical: 8),
          suffix: Icon(CupertinoIcons.mail_solid),
        ),
        CupertinoTextField(
          padding: EdgeInsetsGeometry.symmetric(horizontal: 16, vertical: 8),
          suffix: Icon(CupertinoIcons.eye),
          placeholder: "password",
          obscureText: true,
        ),
      ],
    );
  }
}
