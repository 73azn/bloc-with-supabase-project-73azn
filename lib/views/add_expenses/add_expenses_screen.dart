import 'package:bloc_with_supabase_project_73azn/common/utils/snackbar.dart';
import 'package:bloc_with_supabase_project_73azn/controllers/bloc/add_expenses/add_expenses_bloc.dart';
import 'package:bloc_with_supabase_project_73azn/controllers/bloc/home/home_bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';

class AddExpensesScreen extends StatelessWidget {
  const AddExpensesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AddExpensesBloc(),
      child: BlocConsumer<AddExpensesBloc, AddExpensesState>(
        listener: (context, state) {
          if (state is AddToExpensesState) {
            callToast(
              context,
              "added successfully",
              color: CupertinoColors.systemGreen,
              icon: CupertinoIcons.check_mark,
            );
          }
        },
        builder: (context, state) {
          return Builder(
            builder: (context) {
              final bloc = context.read<AddExpensesBloc>();
              return CupertinoPageScaffold(
                navigationBar: CupertinoNavigationBar(
                  middle: Text("Add expenses"),
                ),
                child: CupertinoFormSection(
                  margin: EdgeInsetsGeometry.only(
                    top: 100,
                    left: 16,
                    right: 16,
                  ),
                  footer: Column(
                    children: [
                      SizedBox(height: 16),
                      Center(
                        child: CupertinoButton.tinted(
                          child: Text("Add"),
                          onPressed: () {
                            bloc.add(DoAddEvent());
                          },
                        ),
                      ),
                    ],
                  ),
                  children: [
                    CupertinoFormRow(
                      prefix: Icon(CupertinoIcons.money_dollar),
                      child: CupertinoTextField(
                        placeholder: "amount",
                        controller: bloc.amountCon,
                      ),
                    ),
                    CupertinoFormRow(
                      prefix: Icon(CupertinoIcons.text_append),
                      child: CupertinoTextField(
                        placeholder: "description",
                        controller: bloc.descriptionCon,
                      ),
                    ),
                    CupertinoFormRow(
                      prefix: Icon(CupertinoIcons.tag),
                      child: CupertinoTextField(
                        placeholder: "catagory",
                        controller: bloc.catagoryCon,
                      ),
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}
