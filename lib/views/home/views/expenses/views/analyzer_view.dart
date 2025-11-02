import 'package:bloc_with_supabase_project_73azn/controllers/bloc/home/home_bloc.dart';
import 'package:bloc_with_supabase_project_73azn/views/home/widgets/expense_widget.dart';
import 'package:flutter/cupertino.dart';
import 'package:enough_platform_widgets/enough_platform_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AnalyzerView extends StatelessWidget {
  const AnalyzerView({super.key});

  Future<int?> _showPicker(BuildContext context, List<String?> categories) {
    int tempSelectedIndex = 0;
    return showCupertinoModalPopup<int>(
      context: context,
      builder: (BuildContext context) => Container(
        height: 250,
        padding: const EdgeInsets.only(top: 6.0),
        margin: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
        ),
        color: CupertinoColors.systemBackground.resolveFrom(context),
        child: SafeArea(
          top: false,
          child: Column(
            children: [
              Container(
                color: CupertinoColors.secondarySystemBackground.resolveFrom(
                  context,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    CupertinoButton(
                      child: const Text('Done'),
                      onPressed: () {
                        Navigator.of(context).pop(tempSelectedIndex);
                      },
                    ),
                  ],
                ),
              ),
              Expanded(
                child: CupertinoPicker(
                  magnification: 1.22,
                  squeeze: 1.2,
                  useMagnifier: true,
                  itemExtent: 32.0,
                  scrollController: FixedExtentScrollController(initialItem: 0),
                  onSelectedItemChanged: (int selectedItem) {
                    tempSelectedIndex = selectedItem;
                    context.read<HomeBloc>().selected = selectedItem;
                  },
                  children: categories
                      .map((t) => Center(child: Text(t!)))
                      .toList(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<HomeBloc>();
    final categories = bloc.catagorys.toList();

    return CupertinoPageScaffold(
      child: Padding(
        padding: const EdgeInsets.only(top: 106.0),
        child: Column(
          children: [
            CupertinoButton(
              child: const Text("Select Category"),
              onPressed: () async {
                final selectedIndex = await _showPicker(context, categories);

                if (selectedIndex != null) {}
              },
            ),
            Expanded(
              child: BlocBuilder<HomeBloc, HomeState>(
                builder: (context, state) {
                  final int selectedIndex = 0;

                  final List<dynamic> filteredExpenses;
                  if (selectedIndex == 0) {
                    filteredExpenses = bloc.expenses;
                  } else {
                    final selectedCategory = categories[selectedIndex];
                    filteredExpenses = bloc.expenses
                        .where((e) => e.category == selectedCategory)
                        .toList();
                  }

                  return ListView.builder(
                    itemCount: filteredExpenses.length,
                    itemBuilder: (BuildContext context, int index) {
                      print("object");
                      return ExpenseWidget(expense: filteredExpenses[index]);
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
