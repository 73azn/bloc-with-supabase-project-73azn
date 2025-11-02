part of 'home_bloc.dart';

@immutable
sealed class HomeState {}

final class HomeInitial extends HomeState {}

class UpdatedState extends HomeState {}

class EmptyState extends HomeState {}

class ErrorState extends HomeState {}

class NullState extends HomeState {}

class ClearEmptyState extends HomeState {}
