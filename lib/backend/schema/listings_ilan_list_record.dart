import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ListingsIlanListRecord extends FirestoreRecord {
  ListingsIlanListRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "accessibleDescription" field.
  String? _accessibleDescription;
  String get accessibleDescription => _accessibleDescription ?? '';
  bool hasAccessibleDescription() => _accessibleDescription != null;

  // "Title" field.
  String? _title;
  String get title => _title ?? '';
  bool hasTitle() => _title != null;

  // "description" field.
  String? _description;
  String get description => _description ?? '';
  bool hasDescription() => _description != null;

  // "location" field.
  LatLng? _location;
  LatLng? get location => _location;
  bool hasLocation() => _location != null;

  // "nearByHospitals" field.
  List<String>? _nearByHospitals;
  List<String> get nearByHospitals => _nearByHospitals ?? const [];
  bool hasNearByHospitals() => _nearByHospitals != null;

  // "nearBySchools" field.
  List<String>? _nearBySchools;
  List<String> get nearBySchools => _nearBySchools ?? const [];
  bool hasNearBySchools() => _nearBySchools != null;

  // "nearByBusStops" field.
  List<String>? _nearByBusStops;
  List<String> get nearByBusStops => _nearByBusStops ?? const [];
  bool hasNearByBusStops() => _nearByBusStops != null;

  // "createdAt" field.
  DateTime? _createdAt;
  DateTime? get createdAt => _createdAt;
  bool hasCreatedAt() => _createdAt != null;

  // "ownerId" field.
  String? _ownerId;
  String get ownerId => _ownerId ?? '';
  bool hasOwnerId() => _ownerId != null;

  // "docId" field.
  String? _docId;
  String get docId => _docId ?? '';
  bool hasDocId() => _docId != null;

  // "multiple_images" field.
  List<String>? _multipleImages;
  List<String> get multipleImages => _multipleImages ?? const [];
  bool hasMultipleImages() => _multipleImages != null;

  void _initializeFields() {
    _accessibleDescription = snapshotData['accessibleDescription'] as String?;
    _title = snapshotData['Title'] as String?;
    _description = snapshotData['description'] as String?;
    _location = snapshotData['location'] as LatLng?;
    _nearByHospitals = getDataList(snapshotData['nearByHospitals']);
    _nearBySchools = getDataList(snapshotData['nearBySchools']);
    _nearByBusStops = getDataList(snapshotData['nearByBusStops']);
    _createdAt = snapshotData['createdAt'] as DateTime?;
    _ownerId = snapshotData['ownerId'] as String?;
    _docId = snapshotData['docId'] as String?;
    _multipleImages = getDataList(snapshotData['multiple_images']);
  }

  static CollectionReference get collection => FirebaseFirestore.instanceFor(
          app: Firebase.app(), databaseId: 'engelsizevim_bucket_region')
      .collection('listings_ilanList');

  static Stream<ListingsIlanListRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => ListingsIlanListRecord.fromSnapshot(s));

  static Future<ListingsIlanListRecord> getDocumentOnce(
          DocumentReference ref) =>
      ref.get().then((s) => ListingsIlanListRecord.fromSnapshot(s));

  static ListingsIlanListRecord fromSnapshot(DocumentSnapshot snapshot) =>
      ListingsIlanListRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static ListingsIlanListRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      ListingsIlanListRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'ListingsIlanListRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is ListingsIlanListRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createListingsIlanListRecordData({
  String? accessibleDescription,
  String? title,
  String? description,
  LatLng? location,
  DateTime? createdAt,
  String? ownerId,
  String? docId,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'accessibleDescription': accessibleDescription,
      'Title': title,
      'description': description,
      'location': location,
      'createdAt': createdAt,
      'ownerId': ownerId,
      'docId': docId,
    }.withoutNulls,
  );

  return firestoreData;
}

class ListingsIlanListRecordDocumentEquality
    implements Equality<ListingsIlanListRecord> {
  const ListingsIlanListRecordDocumentEquality();

  @override
  bool equals(ListingsIlanListRecord? e1, ListingsIlanListRecord? e2) {
    const listEquality = ListEquality();
    return e1?.accessibleDescription == e2?.accessibleDescription &&
        e1?.title == e2?.title &&
        e1?.description == e2?.description &&
        e1?.location == e2?.location &&
        listEquality.equals(e1?.nearByHospitals, e2?.nearByHospitals) &&
        listEquality.equals(e1?.nearBySchools, e2?.nearBySchools) &&
        listEquality.equals(e1?.nearByBusStops, e2?.nearByBusStops) &&
        e1?.createdAt == e2?.createdAt &&
        e1?.ownerId == e2?.ownerId &&
        e1?.docId == e2?.docId &&
        listEquality.equals(e1?.multipleImages, e2?.multipleImages);
  }

  @override
  int hash(ListingsIlanListRecord? e) => const ListEquality().hash([
        e?.accessibleDescription,
        e?.title,
        e?.description,
        e?.location,
        e?.nearByHospitals,
        e?.nearBySchools,
        e?.nearByBusStops,
        e?.createdAt,
        e?.ownerId,
        e?.docId,
        e?.multipleImages
      ]);

  @override
  bool isValidKey(Object? o) => o is ListingsIlanListRecord;
}
