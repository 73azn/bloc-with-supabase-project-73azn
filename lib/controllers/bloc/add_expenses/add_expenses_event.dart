part of 'add_expenses_bloc.dart';

@immutable
sealed class AddExpensesEvent {}

class DoAddEvent extends AddExpensesEvent {}
