import 'package:bloc_with_supabase_project_73azn/views/auth/views/login_view.dart';
import 'package:bloc_with_supabase_project_73azn/views/auth/views/signup_view.dart';
import 'package:flutter/cupertino.dart';

class AuthScreen extends StatelessWidget {
  const AuthScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoTabScaffold(
      tabBar: CupertinoTabBar(
        items: [
          BottomNavigationBarItem(
            icon: Icon(CupertinoIcons.money_dollar),
            label: "old partner",
          ),
          BottomNavigationBarItem(
            icon: Icon(CupertinoIcons.add_circled),
            label: "new partner",
          ),
        ],
      ),
      tabBuilder: (BuildContext context, int index) {
        switch (index) {
          case 0:
            return SafeArea(child: LoginView());
          case 1:
            return SafeArea(child: SignupView());
        }
        return SafeArea(child: LoginView());
      },
    );
  }
}
