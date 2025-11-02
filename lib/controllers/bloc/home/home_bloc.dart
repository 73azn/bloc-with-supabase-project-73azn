import 'package:bloc/bloc.dart';
import 'package:bloc_with_supabase_project_73azn/common/utils/snackbar.dart';
import 'package:bloc_with_supabase_project_73azn/models/expenses/expenses_model.dart';
import 'package:flutter/widgets.dart';
import 'package:fluttertoast/fluttertoast.dart' show FToast;
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:meta/meta.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

part 'home_event.dart';
part 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  SupabaseStreamBuilder items = Supabase.instance.client
      .from('expenses')
      .stream(primaryKey: ['id'])
      .eq('user_id', GetIt.I.get<User>().id)
      .order('created_at');
  FToast fToast = FToast();
  bool checked = false;
  int select = 0;
  int selected = 0;
  Set<String?> catagorys = {'none'};

  List<ExpensesModel> expenses = [];

  HomeBloc() : super(HomeInitial()) {
    on<HomeEvent>((event, emit) {});

    on<ClearEmptyEvent>((event, emit) {
      emit(ClearEmptyState());
    });

    on<DeleteEvent>((event, emit) {
      delete(event.model);
    });

    on<LogoutEvent>((event, emit) {
      event.context.pop();
      Future.delayed(Duration(seconds: 1), () {
        GetIt.I.unregister<User>();
        GetIt.I.unregister<Session>();
      });
    });
    on<ChangeViewEvent>((event, emit) {
      select = event.view;
      emit(UpdatedState());
    });
    on<UpdatedEvent>((event, emit) {
      checked = true;
      print("update");
      if (event.snapshot.hasError) {
        emit(ErrorState());
      } else if (event.snapshot.data == null) {
        emit(NullState());
      } else if (event.snapshot.data!.isEmpty) {
        emit(EmptyState());
      }
      expenses = event.snapshot.data!.map((e) {
        final mod = ExpensesModelMapper.fromMap(e);
        catagorys.add(mod.category);

        return mod;
      }).toList();

      print(catagorys);

      emit(UpdatedState());
    });
  }
}

delete(ExpensesModel model) async {
  model.deleated = true;
  await Supabase.instance.client
      .from('expenses')
      .update(model.toMap())
      .eq('id', model.id);
}
