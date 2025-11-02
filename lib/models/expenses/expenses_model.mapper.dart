// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
// ignore_for_file: type=lint
// ignore_for_file: unused_element, unnecessary_cast, override_on_non_overriding_member
// ignore_for_file: strict_raw_type, inference_failure_on_untyped_parameter

part of 'expenses_model.dart';

class ExpensesModelMapper extends ClassMapperBase<ExpensesModel> {
  ExpensesModelMapper._();

  static ExpensesModelMapper? _instance;
  static ExpensesModelMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = ExpensesModelMapper._());
    }
    return _instance!;
  }

  @override
  final String id = 'ExpensesModel';

  static String _$id(ExpensesModel v) => v.id;
  static const Field<ExpensesModel, String> _f$id = Field('id', _$id);
  static String _$userId(ExpensesModel v) => v.userId;
  static const Field<ExpensesModel, String> _f$userId = Field(
    'userId',
    _$userId,
    key: r'user_id',
  );
  static num _$amount(ExpensesModel v) => v.amount;
  static const Field<ExpensesModel, num> _f$amount = Field('amount', _$amount);
  static String? _$category(ExpensesModel v) => v.category;
  static const Field<ExpensesModel, String> _f$category = Field(
    'category',
    _$category,
  );
  static DateTime _$createdAt(ExpensesModel v) => v.createdAt;
  static const Field<ExpensesModel, DateTime> _f$createdAt = Field(
    'createdAt',
    _$createdAt,
    key: r'created_at',
  );
  static bool _$deleated(ExpensesModel v) => v.deleated;
  static const Field<ExpensesModel, bool> _f$deleated = Field(
    'deleated',
    _$deleated,
  );
  static String? _$description(ExpensesModel v) => v.description;
  static const Field<ExpensesModel, String> _f$description = Field(
    'description',
    _$description,
  );

  @override
  final MappableFields<ExpensesModel> fields = const {
    #id: _f$id,
    #userId: _f$userId,
    #amount: _f$amount,
    #category: _f$category,
    #createdAt: _f$createdAt,
    #deleated: _f$deleated,
    #description: _f$description,
  };

  static ExpensesModel _instantiate(DecodingData data) {
    return ExpensesModel(
      id: data.dec(_f$id),
      userId: data.dec(_f$userId),
      amount: data.dec(_f$amount),
      category: data.dec(_f$category),
      createdAt: data.dec(_f$createdAt),
      deleated: data.dec(_f$deleated),
      description: data.dec(_f$description),
    );
  }

  @override
  final Function instantiate = _instantiate;

  static ExpensesModel fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<ExpensesModel>(map);
  }

  static ExpensesModel fromJson(String json) {
    return ensureInitialized().decodeJson<ExpensesModel>(json);
  }
}

mixin ExpensesModelMappable {
  String toJson() {
    return ExpensesModelMapper.ensureInitialized().encodeJson<ExpensesModel>(
      this as ExpensesModel,
    );
  }

  Map<String, dynamic> toMap() {
    return ExpensesModelMapper.ensureInitialized().encodeMap<ExpensesModel>(
      this as ExpensesModel,
    );
  }

  ExpensesModelCopyWith<ExpensesModel, ExpensesModel, ExpensesModel>
  get copyWith => _ExpensesModelCopyWithImpl<ExpensesModel, ExpensesModel>(
    this as ExpensesModel,
    $identity,
    $identity,
  );
  @override
  String toString() {
    return ExpensesModelMapper.ensureInitialized().stringifyValue(
      this as ExpensesModel,
    );
  }

  @override
  bool operator ==(Object other) {
    return ExpensesModelMapper.ensureInitialized().equalsValue(
      this as ExpensesModel,
      other,
    );
  }

  @override
  int get hashCode {
    return ExpensesModelMapper.ensureInitialized().hashValue(
      this as ExpensesModel,
    );
  }
}

extension ExpensesModelValueCopy<$R, $Out>
    on ObjectCopyWith<$R, ExpensesModel, $Out> {
  ExpensesModelCopyWith<$R, ExpensesModel, $Out> get $asExpensesModel =>
      $base.as((v, t, t2) => _ExpensesModelCopyWithImpl<$R, $Out>(v, t, t2));
}

abstract class ExpensesModelCopyWith<$R, $In extends ExpensesModel, $Out>
    implements ClassCopyWith<$R, $In, $Out> {
  $R call({
    String? id,
    String? userId,
    num? amount,
    String? category,
    DateTime? createdAt,
    bool? deleated,
    String? description,
  });
  ExpensesModelCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(Then<$Out2, $R2> t);
}

class _ExpensesModelCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, ExpensesModel, $Out>
    implements ExpensesModelCopyWith<$R, ExpensesModel, $Out> {
  _ExpensesModelCopyWithImpl(super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<ExpensesModel> $mapper =
      ExpensesModelMapper.ensureInitialized();
  @override
  $R call({
    String? id,
    String? userId,
    num? amount,
    Object? category = $none,
    DateTime? createdAt,
    bool? deleated,
    Object? description = $none,
  }) => $apply(
    FieldCopyWithData({
      if (id != null) #id: id,
      if (userId != null) #userId: userId,
      if (amount != null) #amount: amount,
      if (category != $none) #category: category,
      if (createdAt != null) #createdAt: createdAt,
      if (deleated != null) #deleated: deleated,
      if (description != $none) #description: description,
    }),
  );
  @override
  ExpensesModel $make(CopyWithData data) => ExpensesModel(
    id: data.get(#id, or: $value.id),
    userId: data.get(#userId, or: $value.userId),
    amount: data.get(#amount, or: $value.amount),
    category: data.get(#category, or: $value.category),
    createdAt: data.get(#createdAt, or: $value.createdAt),
    deleated: data.get(#deleated, or: $value.deleated),
    description: data.get(#description, or: $value.description),
  );

  @override
  ExpensesModelCopyWith<$R2, ExpensesModel, $Out2> $chain<$R2, $Out2>(
    Then<$Out2, $R2> t,
  ) => _ExpensesModelCopyWithImpl<$R2, $Out2>($value, $cast, t);
}

