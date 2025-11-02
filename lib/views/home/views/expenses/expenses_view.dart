import 'package:bloc_with_supabase_project_73azn/common/utils/snackbar.dart';
import 'package:bloc_with_supabase_project_73azn/controllers/bloc/home/home_bloc.dart';
import 'package:bloc_with_supabase_project_73azn/views/home/views/expenses/views/analyzer_view.dart';
import 'package:bloc_with_supabase_project_73azn/views/home/widgets/expense_widget.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class ExpensesView extends StatelessWidget {
  ExpensesView({super.key});

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<HomeBloc>();
    return CupertinoPageScaffold(
      navigationBar: CupertinoNavigationBar(
        middle: BlocBuilder<HomeBloc, HomeState>(
          builder: (context, state) {
            return CupertinoSlidingSegmentedControl(
              groupValue: bloc.select,
              children: {0: Text("all expenses"), 1: Text("analyzer")},

              onValueChanged: (value) {
                bloc.add(ChangeViewEvent(value!));
              },
            );
          },
        ),
      ),
      child: BlocBuilder<HomeBloc, HomeState>(
        builder: (context, state) =>
            bloc.select == 0 ? AllView() : AnalyzerView(),
      ),
    );
  }
}

class AllView extends StatelessWidget {
  AllView({super.key});

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<HomeBloc>();

    return StreamBuilder(
      stream: bloc.items,
      builder: (context, snapshot) {
        if (snapshot.data != null &&
            snapshot.data!.length - bloc.expenses.length > 0) {
          bloc.add(UpdatedEvent(snapshot: snapshot));
        }
        if (!bloc.checked && snapshot.data != null) {
          bloc.add(UpdatedEvent(snapshot: snapshot));
        }
        return BlocBuilder<HomeBloc, HomeState>(
          builder: (context, state) {
            if (state is ClearEmptyState) {
              return Center(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("empty"),
                    CupertinoButton(
                      child: Text("add"),
                      onPressed: () {
                        context.push('/add');
                      },
                    ),
                  ],
                ),
              );
            }
            return Container(
              color: Color(0x00000000), // Your transparent container color
              child: Stack(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 106.0),
                    child: ListView.builder(
                      itemCount: bloc.expenses.length,
                      itemBuilder: (_, index) {
                        return bloc.expenses[index].deleated == true
                            ? null
                            : ExpenseWidget(expense: bloc.expenses[index]);
                      },
                      padding: const EdgeInsets.only(bottom: 160.0),
                    ),
                  ),

                  Align(
                    alignment: Alignment.bottomCenter,
                    child: Padding(
                      padding: const EdgeInsets.only(bottom: 106.0),
                      child: SizedBox(
                        width: 180,
                        child: CupertinoButton.filled(
                          // Kept .filled for the blue button
                          child: Text("add"),
                          onPressed: () {
                            context.push('/add');
                          },
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}
