import 'package:bloc_with_supabase_project_73azn/controllers/bloc/home/home_bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<HomeBloc>();
    return CupertinoPageScaffold(
      navigationBar: CupertinoNavigationBar(middle: Text("Profile")),
      child: Center(
        child: Column(
          spacing: 8,
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,

          children: [
            Text(GetIt.I.get<User>().email!),
            Text("Amount of expenses recorded: ${bloc.expenses.length}"),
            CupertinoButton.filled(
              child: Text("logout"),
              onPressed: () {
                bloc.add(LogoutEvent(context));
              },
            ),
          ],
        ),
      ),
    );
  }
}
