import 'package:bloc_with_supabase_project_73azn/common/utils/snackbar.dart';
import 'package:bloc_with_supabase_project_73azn/controllers/bloc/home/home_bloc.dart';
import 'package:bloc_with_supabase_project_73azn/views/home/views/expenses/expenses_view.dart';
import 'package:bloc_with_supabase_project_73azn/views/home/views/profile_view.dart';
import 'package:bloc_with_supabase_project_73azn/views/home/widgets/expense_widget.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<HomeBloc>();
    return BlocListener<HomeBloc, HomeState>(
      listener: (context, state) {
        if (state is EmptyState) {
          callToast(context, "please add expenses", icon: CupertinoIcons.info);
          bloc.add(ClearEmptyEvent());
        }
      },
      child: CupertinoTabScaffold(
        tabBar: CupertinoTabBar(
          items: [
            BottomNavigationBarItem(
              icon: Icon(CupertinoIcons.money_dollar_circle_fill),
              label: "Expenses",
            ),
            BottomNavigationBarItem(
              icon: Icon(CupertinoIcons.person),
              label: "Profile",
            ),
          ],
        ),
        tabBuilder: (BuildContext context, int index) {
          switch (index) {
            case 0:
              return ExpensesView();
            case 1:
              return ProfileView();
          }

          return ExpensesView();
        },
      ),
    );
  }
}
