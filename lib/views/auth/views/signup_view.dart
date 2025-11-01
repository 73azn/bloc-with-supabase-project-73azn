import 'package:flutter/cupertino.dart';

class SignupView extends StatelessWidget {
  const SignupView({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoFormSection(
      footer: Center(
        child: CupertinoButton(child: Text("Sign-up"), onPressed: () {}),
      ),
      children: [Text("data"), Text("data"), Text("data")],
    );
  }
}
