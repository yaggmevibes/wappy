import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ServicesRecord extends FirestoreRecord {
  ServicesRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "service_Name" field.
  String? _serviceName;
  String get serviceName => _serviceName ?? '';
  bool hasServiceName() => _serviceName != null;

  // "service_Price" field.
  double? _servicePrice;
  double get servicePrice => _servicePrice ?? 0.0;
  bool hasServicePrice() => _servicePrice != null;

  // "service_Duration" field.
  String? _serviceDuration;
  String get serviceDuration => _serviceDuration ?? '';
  bool hasServiceDuration() => _serviceDuration != null;

  // "service_Category" field.
  String? _serviceCategory;
  String get serviceCategory => _serviceCategory ?? '';
  bool hasServiceCategory() => _serviceCategory != null;

  DocumentReference get parentReference => reference.parent.parent!;

  void _initializeFields() {
    _serviceName = snapshotData['service_Name'] as String?;
    _servicePrice = castToType<double>(snapshotData['service_Price']);
    _serviceDuration = snapshotData['service_Duration'] as String?;
    _serviceCategory = snapshotData['service_Category'] as String?;
  }

  static Query<Map<String, dynamic>> collection([DocumentReference? parent]) =>
      parent != null
          ? parent.collection('Services')
          : FirebaseFirestore.instanceFor(
                  app: Firebase.app(),
                  databaseId:
                      'https://wappy-61val6-default-rtdb.firebaseio.com/')
              .collectionGroup('Services');

  static DocumentReference createDoc(DocumentReference parent, {String? id}) =>
      parent.collection('Services').doc(id);

  static Stream<ServicesRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => ServicesRecord.fromSnapshot(s));

  static Future<ServicesRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => ServicesRecord.fromSnapshot(s));

  static ServicesRecord fromSnapshot(DocumentSnapshot snapshot) =>
      ServicesRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static ServicesRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      ServicesRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'ServicesRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is ServicesRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createServicesRecordData({
  String? serviceName,
  double? servicePrice,
  String? serviceDuration,
  String? serviceCategory,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'service_Name': serviceName,
      'service_Price': servicePrice,
      'service_Duration': serviceDuration,
      'service_Category': serviceCategory,
    }.withoutNulls,
  );

  return firestoreData;
}

class ServicesRecordDocumentEquality implements Equality<ServicesRecord> {
  const ServicesRecordDocumentEquality();

  @override
  bool equals(ServicesRecord? e1, ServicesRecord? e2) {
    return e1?.serviceName == e2?.serviceName &&
        e1?.servicePrice == e2?.servicePrice &&
        e1?.serviceDuration == e2?.serviceDuration &&
        e1?.serviceCategory == e2?.serviceCategory;
  }

  @override
  int hash(ServicesRecord? e) => const ListEquality().hash([
        e?.serviceName,
        e?.servicePrice,
        e?.serviceDuration,
        e?.serviceCategory
      ]);

  @override
  bool isValidKey(Object? o) => o is ServicesRecord;
}
