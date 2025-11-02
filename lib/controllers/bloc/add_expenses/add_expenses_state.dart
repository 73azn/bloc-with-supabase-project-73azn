part of 'add_expenses_bloc.dart';

@immutable
sealed class AddExpensesState {}

final class AddExpensesInitial extends AddExpensesState {}

class AddToExpensesState extends AddExpensesState {}

class EmptyFieldState extends AddExpensesState {}

class ErrorState extends AddExpensesState {}
