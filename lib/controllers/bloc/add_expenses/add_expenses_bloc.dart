import 'package:bloc/bloc.dart';
import 'package:bloc_with_supabase_project_73azn/models/expenses/expenses_model.dart';
import 'package:flutter/cupertino.dart';
import 'package:get_it/get_it.dart';
import 'package:meta/meta.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:uuid/uuid.dart';
import 'package:uuid/v4.dart';

part 'add_expenses_event.dart';
part 'add_expenses_state.dart';

class AddExpensesBloc extends Bloc<AddExpensesEvent, AddExpensesState> {
  TextEditingController amountCon = TextEditingController();
  TextEditingController descriptionCon = TextEditingController();
  TextEditingController catagoryCon = TextEditingController();
  AddExpensesBloc() : super(AddExpensesInitial()) {
    on<AddExpensesEvent>((event, emit) async {
      ExpensesModel expensesModel = ExpensesModel(
        id: UuidV4().generate(),
        userId: GetIt.I.get<User>().id,
        amount: num.parse(amountCon.text),
        category: catagoryCon.text,
        createdAt: DateTime.now(),
        deleated: false,
        description: descriptionCon.text,
      );

      await Supabase.instance.client
          .from('expenses')
          .insert(expensesModel.toMap());

      emit(AddToExpensesState());
    });
  }
}
