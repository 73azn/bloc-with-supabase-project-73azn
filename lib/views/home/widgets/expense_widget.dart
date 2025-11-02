import 'package:bloc_with_supabase_project_73azn/controllers/bloc/home/home_bloc.dart';
import 'package:bloc_with_supabase_project_73azn/models/expenses/expenses_model.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:focused_menu/focused_menu.dart';
import 'package:focused_menu/modals.dart';

class ExpenseWidget extends StatelessWidget {
  final ExpensesModel expense;
  const ExpenseWidget({super.key, required this.expense});

  @override
  Widget build(BuildContext context) {
    return FocusedMenuHolder(
      menuWidth: MediaQuery.of(context).size.width * 0.50,
      blurSize: 1.0,
      menuItemExtent: 45,
      menuBoxDecoration: BoxDecoration(
        color: Colors.grey,
        borderRadius: BorderRadius.all(Radius.circular(15.0)),
      ),
      duration: Duration(milliseconds: 100),
      animateMenuItems: true,
      blurBackgroundColor: Colors.black54,
      menuOffset: 1.0, // Offset value to show menuItem from the selected item
      bottomOffsetHeight: 80.0,
      onPressed: () {},
      menuItems: [
        FocusedMenuItem(
          title: Text("Delete"),
          onPressed: () {
            context.read<HomeBloc>().add(DeleteEvent(expense));
          },
        ),
      ],
      child: Column(
        children: [
          Divider(),

          Row(
            children: [
              Icon(CupertinoIcons.money_dollar),
              Text(expense.amount.toString()),
              SizedBox(width: 8),
              Expanded(
                child: Text(
                  expense.description ?? "not descriped",
                  overflow: TextOverflow.fade,
                  maxLines: 1,
                  softWrap: false,
                ),
              ),
            ],
          ),
          Center(
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              decoration: BoxDecoration(
                border: Border.all(),
                borderRadius: BorderRadius.all(Radius.circular(8)),
              ),
              child: Text(expense.category ?? "not catagorized"),
            ),
          ),
          Divider(),
        ],
      ),
    );
  }
}
