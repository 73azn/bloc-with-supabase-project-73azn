part of 'home_bloc.dart';

@immutable
sealed class HomeEvent {}

class UpdatedEvent extends HomeEvent {
  AsyncSnapshot<List<Map<String, dynamic>>> snapshot;
  UpdatedEvent({required this.snapshot});
}

class RefreshEvent extends HomeEvent {}

class ChangeViewEvent extends HomeEvent {
  int view;
  ChangeViewEvent(this.view);
}

class LogoutEvent extends HomeEvent {
  BuildContext context;
  LogoutEvent(this.context);
}

class ClearEmptyEvent extends HomeEvent {}

class DeleteEvent extends HomeEvent {
  ExpensesModel model;
  DeleteEvent(this.model);
}
