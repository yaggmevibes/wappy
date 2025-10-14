// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';

import '/flutter_flow/flutter_flow_util.dart';

class ServiceTypesStruct extends FFFirebaseStruct {
  ServiceTypesStruct({
    String? name,
    double? price,
    String? duration,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _name = name,
        _price = price,
        _duration = duration,
        super(firestoreUtilData);

  // "Name" field.
  String? _name;
  String get name => _name ?? '';
  set name(String? val) => _name = val;

  bool hasName() => _name != null;

  // "Price" field.
  double? _price;
  double get price => _price ?? 0.0;
  set price(double? val) => _price = val;

  void incrementPrice(double amount) => price = price + amount;

  bool hasPrice() => _price != null;

  // "Duration" field.
  String? _duration;
  String get duration => _duration ?? '';
  set duration(String? val) => _duration = val;

  bool hasDuration() => _duration != null;

  static ServiceTypesStruct fromMap(Map<String, dynamic> data) =>
      ServiceTypesStruct(
        name: data['Name'] as String?,
        price: castToType<double>(data['Price']),
        duration: data['Duration'] as String?,
      );

  static ServiceTypesStruct? maybeFromMap(dynamic data) => data is Map
      ? ServiceTypesStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'Name': _name,
        'Price': _price,
        'Duration': _duration,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'Name': serializeParam(
          _name,
          ParamType.String,
        ),
        'Price': serializeParam(
          _price,
          ParamType.double,
        ),
        'Duration': serializeParam(
          _duration,
          ParamType.String,
        ),
      }.withoutNulls;

  static ServiceTypesStruct fromSerializableMap(Map<String, dynamic> data) =>
      ServiceTypesStruct(
        name: deserializeParam(
          data['Name'],
          ParamType.String,
          false,
        ),
        price: deserializeParam(
          data['Price'],
          ParamType.double,
          false,
        ),
        duration: deserializeParam(
          data['Duration'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'ServiceTypesStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is ServiceTypesStruct &&
        name == other.name &&
        price == other.price &&
        duration == other.duration;
  }

  @override
  int get hashCode => const ListEquality().hash([name, price, duration]);
}

ServiceTypesStruct createServiceTypesStruct({
  String? name,
  double? price,
  String? duration,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    ServiceTypesStruct(
      name: name,
      price: price,
      duration: duration,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

ServiceTypesStruct? updateServiceTypesStruct(
  ServiceTypesStruct? serviceTypes, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    serviceTypes
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addServiceTypesStructData(
  Map<String, dynamic> firestoreData,
  ServiceTypesStruct? serviceTypes,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (serviceTypes == null) {
    return;
  }
  if (serviceTypes.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && serviceTypes.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final serviceTypesData =
      getServiceTypesFirestoreData(serviceTypes, forFieldValue);
  final nestedData =
      serviceTypesData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = serviceTypes.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getServiceTypesFirestoreData(
  ServiceTypesStruct? serviceTypes, [
  bool forFieldValue = false,
]) {
  if (serviceTypes == null) {
    return {};
  }
  final firestoreData = mapToFirestore(serviceTypes.toMap());

  // Add any Firestore field values
  serviceTypes.firestoreUtilData.fieldValues
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getServiceTypesListFirestoreData(
  List<ServiceTypesStruct>? serviceTypess,
) =>
    serviceTypess?.map((e) => getServiceTypesFirestoreData(e, true)).toList() ??
    [];
