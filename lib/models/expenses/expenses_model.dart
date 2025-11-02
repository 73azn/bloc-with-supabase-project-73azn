import 'package:dart_mappable/dart_mappable.dart';

part 'expenses_model.mapper.dart';

@MappableClass()
class ExpensesModel with ExpensesModelMappable {
  String id;
  @MappableField(key: "user_id")
  String userId;
  num amount;
  String? description;
  String? category;
  bool deleated;
  @MappableField(key: "created_at")
  DateTime createdAt;
  ExpensesModel({
    required this.id,
    required this.userId,
    required this.amount,
    required this.category,
    required this.createdAt,
    required this.deleated,
    required this.description,
  });
}
