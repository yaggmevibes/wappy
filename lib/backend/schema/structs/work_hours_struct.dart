// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';

import '/flutter_flow/flutter_flow_util.dart';

class WorkHoursStruct extends FFFirebaseStruct {
  WorkHoursStruct({
    String? weekName,
    String? status,
    String? from,
    String? to,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _weekName = weekName,
        _status = status,
        _from = from,
        _to = to,
        super(firestoreUtilData);

  // "WeekName" field.
  String? _weekName;
  String get weekName => _weekName ?? '';
  set weekName(String? val) => _weekName = val;

  bool hasWeekName() => _weekName != null;

  // "Status" field.
  String? _status;
  String get status => _status ?? '';
  set status(String? val) => _status = val;

  bool hasStatus() => _status != null;

  // "From" field.
  String? _from;
  String get from => _from ?? '';
  set from(String? val) => _from = val;

  bool hasFrom() => _from != null;

  // "To" field.
  String? _to;
  String get to => _to ?? '';
  set to(String? val) => _to = val;

  bool hasTo() => _to != null;

  static WorkHoursStruct fromMap(Map<String, dynamic> data) => WorkHoursStruct(
        weekName: data['WeekName'] as String?,
        status: data['Status'] as String?,
        from: data['From'] as String?,
        to: data['To'] as String?,
      );

  static WorkHoursStruct? maybeFromMap(dynamic data) => data is Map
      ? WorkHoursStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'WeekName': _weekName,
        'Status': _status,
        'From': _from,
        'To': _to,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'WeekName': serializeParam(
          _weekName,
          ParamType.String,
        ),
        'Status': serializeParam(
          _status,
          ParamType.String,
        ),
        'From': serializeParam(
          _from,
          ParamType.String,
        ),
        'To': serializeParam(
          _to,
          ParamType.String,
        ),
      }.withoutNulls;

  static WorkHoursStruct fromSerializableMap(Map<String, dynamic> data) =>
      WorkHoursStruct(
        weekName: deserializeParam(
          data['WeekName'],
          ParamType.String,
          false,
        ),
        status: deserializeParam(
          data['Status'],
          ParamType.String,
          false,
        ),
        from: deserializeParam(
          data['From'],
          ParamType.String,
          false,
        ),
        to: deserializeParam(
          data['To'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'WorkHoursStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is WorkHoursStruct &&
        weekName == other.weekName &&
        status == other.status &&
        from == other.from &&
        to == other.to;
  }

  @override
  int get hashCode => const ListEquality().hash([weekName, status, from, to]);
}

WorkHoursStruct createWorkHoursStruct({
  String? weekName,
  String? status,
  String? from,
  String? to,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    WorkHoursStruct(
      weekName: weekName,
      status: status,
      from: from,
      to: to,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

WorkHoursStruct? updateWorkHoursStruct(
  WorkHoursStruct? workHours, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    workHours
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addWorkHoursStructData(
  Map<String, dynamic> firestoreData,
  WorkHoursStruct? workHours,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (workHours == null) {
    return;
  }
  if (workHours.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && workHours.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final workHoursData = getWorkHoursFirestoreData(workHours, forFieldValue);
  final nestedData = workHoursData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = workHours.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getWorkHoursFirestoreData(
  WorkHoursStruct? workHours, [
  bool forFieldValue = false,
]) {
  if (workHours == null) {
    return {};
  }
  final firestoreData = mapToFirestore(workHours.toMap());

  // Add any Firestore field values
  workHours.firestoreUtilData.fieldValues
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getWorkHoursListFirestoreData(
  List<WorkHoursStruct>? workHourss,
) =>
    workHourss?.map((e) => getWorkHoursFirestoreData(e, true)).toList() ?? [];
