import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class BookingsRecord extends FirestoreRecord {
  BookingsRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "userRef" field.
  DocumentReference? _userRef;
  DocumentReference? get userRef => _userRef;
  bool hasUserRef() => _userRef != null;

  // "salonRef" field.
  DocumentReference? _salonRef;
  DocumentReference? get salonRef => _salonRef;
  bool hasSalonRef() => _salonRef != null;

  // "bookingDate" field.
  DateTime? _bookingDate;
  DateTime? get bookingDate => _bookingDate;
  bool hasBookingDate() => _bookingDate != null;

  // "durationHours" field.
  String? _durationHours;
  String get durationHours => _durationHours ?? '';
  bool hasDurationHours() => _durationHours != null;

  // "status" field.
  String? _status;
  String get status => _status ?? '';
  bool hasStatus() => _status != null;

  // "notes" field.
  String? _notes;
  String get notes => _notes ?? '';
  bool hasNotes() => _notes != null;

  // "createdTime" field.
  DateTime? _createdTime;
  DateTime? get createdTime => _createdTime;
  bool hasCreatedTime() => _createdTime != null;

  // "expertName" field.
  String? _expertName;
  String get expertName => _expertName ?? '';
  bool hasExpertName() => _expertName != null;

  // "totalPrice" field.
  double? _totalPrice;
  double get totalPrice => _totalPrice ?? 0.0;
  bool hasTotalPrice() => _totalPrice != null;

  // "selectedTimeSlot" field.
  String? _selectedTimeSlot;
  String get selectedTimeSlot => _selectedTimeSlot ?? '';
  bool hasSelectedTimeSlot() => _selectedTimeSlot != null;

  // "bookingId" field.
  String? _bookingId;
  String get bookingId => _bookingId ?? '';
  bool hasBookingId() => _bookingId != null;

  // "paymentMethod" field.
  PaymentsStruct? _paymentMethod;
  PaymentsStruct get paymentMethod => _paymentMethod ?? PaymentsStruct();
  bool hasPaymentMethod() => _paymentMethod != null;

  // "services" field.
  List<DocumentReference>? _services;
  List<DocumentReference> get services => _services ?? const [];
  bool hasServices() => _services != null;

  // "email" field.
  String? _email;
  String get email => _email ?? '';
  bool hasEmail() => _email != null;

  // "display_name" field.
  String? _displayName;
  String get displayName => _displayName ?? '';
  bool hasDisplayName() => _displayName != null;

  // "photo_url" field.
  String? _photoUrl;
  String get photoUrl => _photoUrl ?? '';
  bool hasPhotoUrl() => _photoUrl != null;

  // "uid" field.
  String? _uid;
  String get uid => _uid ?? '';
  bool hasUid() => _uid != null;

  // "phone_number" field.
  String? _phoneNumber;
  String get phoneNumber => _phoneNumber ?? '';
  bool hasPhoneNumber() => _phoneNumber != null;

  void _initializeFields() {
    _userRef = snapshotData['userRef'] as DocumentReference?;
    _salonRef = snapshotData['salonRef'] as DocumentReference?;
    _bookingDate = snapshotData['bookingDate'] as DateTime?;
    _durationHours = snapshotData['durationHours'] as String?;
    _status = snapshotData['status'] as String?;
    _notes = snapshotData['notes'] as String?;
    _createdTime = snapshotData['createdTime'] as DateTime?;
    _expertName = snapshotData['expertName'] as String?;
    _totalPrice = castToType<double>(snapshotData['totalPrice']);
    _selectedTimeSlot = snapshotData['selectedTimeSlot'] as String?;
    _bookingId = snapshotData['bookingId'] as String?;
    _paymentMethod = snapshotData['paymentMethod'] is PaymentsStruct
        ? snapshotData['paymentMethod']
        : PaymentsStruct.maybeFromMap(snapshotData['paymentMethod']);
    _services = getDataList(snapshotData['services']);
    _email = snapshotData['email'] as String?;
    _displayName = snapshotData['display_name'] as String?;
    _photoUrl = snapshotData['photo_url'] as String?;
    _uid = snapshotData['uid'] as String?;
    _phoneNumber = snapshotData['phone_number'] as String?;
  }

  static CollectionReference get collection => FirebaseFirestore.instanceFor(
          app: Firebase.app(),
          databaseId: 'https://wappy-61val6-default-rtdb.firebaseio.com/')
      .collection('Bookings');

  static Stream<BookingsRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => BookingsRecord.fromSnapshot(s));

  static Future<BookingsRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => BookingsRecord.fromSnapshot(s));

  static BookingsRecord fromSnapshot(DocumentSnapshot snapshot) =>
      BookingsRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static BookingsRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      BookingsRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'BookingsRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is BookingsRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createBookingsRecordData({
  DocumentReference? userRef,
  DocumentReference? salonRef,
  DateTime? bookingDate,
  String? durationHours,
  String? status,
  String? notes,
  DateTime? createdTime,
  String? expertName,
  double? totalPrice,
  String? selectedTimeSlot,
  String? bookingId,
  PaymentsStruct? paymentMethod,
  String? email,
  String? displayName,
  String? photoUrl,
  String? uid,
  String? phoneNumber,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'userRef': userRef,
      'salonRef': salonRef,
      'bookingDate': bookingDate,
      'durationHours': durationHours,
      'status': status,
      'notes': notes,
      'createdTime': createdTime,
      'expertName': expertName,
      'totalPrice': totalPrice,
      'selectedTimeSlot': selectedTimeSlot,
      'bookingId': bookingId,
      'paymentMethod': PaymentsStruct().toMap(),
      'email': email,
      'display_name': displayName,
      'photo_url': photoUrl,
      'uid': uid,
      'phone_number': phoneNumber,
    }.withoutNulls,
  );

  // Handle nested data for "paymentMethod" field.
  addPaymentsStructData(firestoreData, paymentMethod, 'paymentMethod');

  return firestoreData;
}

class BookingsRecordDocumentEquality implements Equality<BookingsRecord> {
  const BookingsRecordDocumentEquality();

  @override
  bool equals(BookingsRecord? e1, BookingsRecord? e2) {
    const listEquality = ListEquality();
    return e1?.userRef == e2?.userRef &&
        e1?.salonRef == e2?.salonRef &&
        e1?.bookingDate == e2?.bookingDate &&
        e1?.durationHours == e2?.durationHours &&
        e1?.status == e2?.status &&
        e1?.notes == e2?.notes &&
        e1?.createdTime == e2?.createdTime &&
        e1?.expertName == e2?.expertName &&
        e1?.totalPrice == e2?.totalPrice &&
        e1?.selectedTimeSlot == e2?.selectedTimeSlot &&
        e1?.bookingId == e2?.bookingId &&
        e1?.paymentMethod == e2?.paymentMethod &&
        listEquality.equals(e1?.services, e2?.services) &&
        e1?.email == e2?.email &&
        e1?.displayName == e2?.displayName &&
        e1?.photoUrl == e2?.photoUrl &&
        e1?.uid == e2?.uid &&
        e1?.phoneNumber == e2?.phoneNumber;
  }

  @override
  int hash(BookingsRecord? e) => const ListEquality().hash([
        e?.userRef,
        e?.salonRef,
        e?.bookingDate,
        e?.durationHours,
        e?.status,
        e?.notes,
        e?.createdTime,
        e?.expertName,
        e?.totalPrice,
        e?.selectedTimeSlot,
        e?.bookingId,
        e?.paymentMethod,
        e?.services,
        e?.email,
        e?.displayName,
        e?.photoUrl,
        e?.uid,
        e?.phoneNumber
      ]);

  @override
  bool isValidKey(Object? o) => o is BookingsRecord;
}
