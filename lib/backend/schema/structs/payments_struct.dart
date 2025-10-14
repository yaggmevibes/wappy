// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';

import '/flutter_flow/flutter_flow_util.dart';

class PaymentsStruct extends FFFirebaseStruct {
  PaymentsStruct({
    String? title,
    String? img,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _title = title,
        _img = img,
        super(firestoreUtilData);

  // "Title" field.
  String? _title;
  String get title => _title ?? '';
  set title(String? val) => _title = val;

  bool hasTitle() => _title != null;

  // "Img" field.
  String? _img;
  String get img => _img ?? '';
  set img(String? val) => _img = val;

  bool hasImg() => _img != null;

  static PaymentsStruct fromMap(Map<String, dynamic> data) => PaymentsStruct(
        title: data['Title'] as String?,
        img: data['Img'] as String?,
      );

  static PaymentsStruct? maybeFromMap(dynamic data) =>
      data is Map ? PaymentsStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'Title': _title,
        'Img': _img,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'Title': serializeParam(
          _title,
          ParamType.String,
        ),
        'Img': serializeParam(
          _img,
          ParamType.String,
        ),
      }.withoutNulls;

  static PaymentsStruct fromSerializableMap(Map<String, dynamic> data) =>
      PaymentsStruct(
        title: deserializeParam(
          data['Title'],
          ParamType.String,
          false,
        ),
        img: deserializeParam(
          data['Img'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'PaymentsStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is PaymentsStruct && title == other.title && img == other.img;
  }

  @override
  int get hashCode => const ListEquality().hash([title, img]);
}

PaymentsStruct createPaymentsStruct({
  String? title,
  String? img,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    PaymentsStruct(
      title: title,
      img: img,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

PaymentsStruct? updatePaymentsStruct(
  PaymentsStruct? payments, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    payments
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addPaymentsStructData(
  Map<String, dynamic> firestoreData,
  PaymentsStruct? payments,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (payments == null) {
    return;
  }
  if (payments.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && payments.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final paymentsData = getPaymentsFirestoreData(payments, forFieldValue);
  final nestedData = paymentsData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = payments.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getPaymentsFirestoreData(
  PaymentsStruct? payments, [
  bool forFieldValue = false,
]) {
  if (payments == null) {
    return {};
  }
  final firestoreData = mapToFirestore(payments.toMap());

  // Add any Firestore field values
  payments.firestoreUtilData.fieldValues
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getPaymentsListFirestoreData(
  List<PaymentsStruct>? paymentss,
) =>
    paymentss?.map((e) => getPaymentsFirestoreData(e, true)).toList() ?? [];
