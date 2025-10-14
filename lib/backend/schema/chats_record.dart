import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ChatsRecord extends FirestoreRecord {
  ChatsRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "salonRef" field.
  DocumentReference? _salonRef;
  DocumentReference? get salonRef => _salonRef;
  bool hasSalonRef() => _salonRef != null;

  // "lastMessage" field.
  String? _lastMessage;
  String get lastMessage => _lastMessage ?? '';
  bool hasLastMessage() => _lastMessage != null;

  // "last_updated" field.
  DateTime? _lastUpdated;
  DateTime? get lastUpdated => _lastUpdated;
  bool hasLastUpdated() => _lastUpdated != null;

  // "userIds" field.
  List<DocumentReference>? _userIds;
  List<DocumentReference> get userIds => _userIds ?? const [];
  bool hasUserIds() => _userIds != null;

  // "time" field.
  DateTime? _time;
  DateTime? get time => _time;
  bool hasTime() => _time != null;

  // "bookingRef" field.
  DocumentReference? _bookingRef;
  DocumentReference? get bookingRef => _bookingRef;
  bool hasBookingRef() => _bookingRef != null;

  // "lastSeenBy" field.
  List<DocumentReference>? _lastSeenBy;
  List<DocumentReference> get lastSeenBy => _lastSeenBy ?? const [];
  bool hasLastSeenBy() => _lastSeenBy != null;

  void _initializeFields() {
    _salonRef = snapshotData['salonRef'] as DocumentReference?;
    _lastMessage = snapshotData['lastMessage'] as String?;
    _lastUpdated = snapshotData['last_updated'] as DateTime?;
    _userIds = getDataList(snapshotData['userIds']);
    _time = snapshotData['time'] as DateTime?;
    _bookingRef = snapshotData['bookingRef'] as DocumentReference?;
    _lastSeenBy = getDataList(snapshotData['lastSeenBy']);
  }

  static CollectionReference get collection => FirebaseFirestore.instanceFor(
          app: Firebase.app(),
          databaseId: 'https://wappy-61val6-default-rtdb.firebaseio.com/')
      .collection('Chats');

  static Stream<ChatsRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => ChatsRecord.fromSnapshot(s));

  static Future<ChatsRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => ChatsRecord.fromSnapshot(s));

  static ChatsRecord fromSnapshot(DocumentSnapshot snapshot) => ChatsRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static ChatsRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      ChatsRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'ChatsRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is ChatsRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createChatsRecordData({
  DocumentReference? salonRef,
  String? lastMessage,
  DateTime? lastUpdated,
  DateTime? time,
  DocumentReference? bookingRef,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'salonRef': salonRef,
      'lastMessage': lastMessage,
      'last_updated': lastUpdated,
      'time': time,
      'bookingRef': bookingRef,
    }.withoutNulls,
  );

  return firestoreData;
}

class ChatsRecordDocumentEquality implements Equality<ChatsRecord> {
  const ChatsRecordDocumentEquality();

  @override
  bool equals(ChatsRecord? e1, ChatsRecord? e2) {
    const listEquality = ListEquality();
    return e1?.salonRef == e2?.salonRef &&
        e1?.lastMessage == e2?.lastMessage &&
        e1?.lastUpdated == e2?.lastUpdated &&
        listEquality.equals(e1?.userIds, e2?.userIds) &&
        e1?.time == e2?.time &&
        e1?.bookingRef == e2?.bookingRef &&
        listEquality.equals(e1?.lastSeenBy, e2?.lastSeenBy);
  }

  @override
  int hash(ChatsRecord? e) => const ListEquality().hash([
        e?.salonRef,
        e?.lastMessage,
        e?.lastUpdated,
        e?.userIds,
        e?.time,
        e?.bookingRef,
        e?.lastSeenBy
      ]);

  @override
  bool isValidKey(Object? o) => o is ChatsRecord;
}
