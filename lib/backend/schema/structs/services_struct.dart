// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';

import '/flutter_flow/flutter_flow_util.dart';

class ServicesStruct extends FFFirebaseStruct {
  ServicesStruct({
    String? serviceName,
    double? servicePrice,
    String? serviceDuration,
    String? serviceCategory,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _serviceName = serviceName,
        _servicePrice = servicePrice,
        _serviceDuration = serviceDuration,
        _serviceCategory = serviceCategory,
        super(firestoreUtilData);

  // "serviceName" field.
  String? _serviceName;
  String get serviceName => _serviceName ?? '';
  set serviceName(String? val) => _serviceName = val;

  bool hasServiceName() => _serviceName != null;

  // "servicePrice" field.
  double? _servicePrice;
  double get servicePrice => _servicePrice ?? 0.0;
  set servicePrice(double? val) => _servicePrice = val;

  void incrementServicePrice(double amount) =>
      servicePrice = servicePrice + amount;

  bool hasServicePrice() => _servicePrice != null;

  // "serviceDuration" field.
  String? _serviceDuration;
  String get serviceDuration => _serviceDuration ?? '';
  set serviceDuration(String? val) => _serviceDuration = val;

  bool hasServiceDuration() => _serviceDuration != null;

  // "serviceCategory" field.
  String? _serviceCategory;
  String get serviceCategory => _serviceCategory ?? '';
  set serviceCategory(String? val) => _serviceCategory = val;

  bool hasServiceCategory() => _serviceCategory != null;

  static ServicesStruct fromMap(Map<String, dynamic> data) => ServicesStruct(
        serviceName: data['serviceName'] as String?,
        servicePrice: castToType<double>(data['servicePrice']),
        serviceDuration: data['serviceDuration'] as String?,
        serviceCategory: data['serviceCategory'] as String?,
      );

  static ServicesStruct? maybeFromMap(dynamic data) =>
      data is Map ? ServicesStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'serviceName': _serviceName,
        'servicePrice': _servicePrice,
        'serviceDuration': _serviceDuration,
        'serviceCategory': _serviceCategory,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'serviceName': serializeParam(
          _serviceName,
          ParamType.String,
        ),
        'servicePrice': serializeParam(
          _servicePrice,
          ParamType.double,
        ),
        'serviceDuration': serializeParam(
          _serviceDuration,
          ParamType.String,
        ),
        'serviceCategory': serializeParam(
          _serviceCategory,
          ParamType.String,
        ),
      }.withoutNulls;

  static ServicesStruct fromSerializableMap(Map<String, dynamic> data) =>
      ServicesStruct(
        serviceName: deserializeParam(
          data['serviceName'],
          ParamType.String,
          false,
        ),
        servicePrice: deserializeParam(
          data['servicePrice'],
          ParamType.double,
          false,
        ),
        serviceDuration: deserializeParam(
          data['serviceDuration'],
          ParamType.String,
          false,
        ),
        serviceCategory: deserializeParam(
          data['serviceCategory'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'ServicesStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is ServicesStruct &&
        serviceName == other.serviceName &&
        servicePrice == other.servicePrice &&
        serviceDuration == other.serviceDuration &&
        serviceCategory == other.serviceCategory;
  }

  @override
  int get hashCode => const ListEquality()
      .hash([serviceName, servicePrice, serviceDuration, serviceCategory]);
}

ServicesStruct createServicesStruct({
  String? serviceName,
  double? servicePrice,
  String? serviceDuration,
  String? serviceCategory,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    ServicesStruct(
      serviceName: serviceName,
      servicePrice: servicePrice,
      serviceDuration: serviceDuration,
      serviceCategory: serviceCategory,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

ServicesStruct? updateServicesStruct(
  ServicesStruct? services, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    services
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addServicesStructData(
  Map<String, dynamic> firestoreData,
  ServicesStruct? services,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (services == null) {
    return;
  }
  if (services.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && services.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final servicesData = getServicesFirestoreData(services, forFieldValue);
  final nestedData = servicesData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = services.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getServicesFirestoreData(
  ServicesStruct? services, [
  bool forFieldValue = false,
]) {
  if (services == null) {
    return {};
  }
  final firestoreData = mapToFirestore(services.toMap());

  // Add any Firestore field values
  services.firestoreUtilData.fieldValues
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getServicesListFirestoreData(
  List<ServicesStruct>? servicess,
) =>
    servicess?.map((e) => getServicesFirestoreData(e, true)).toList() ?? [];
