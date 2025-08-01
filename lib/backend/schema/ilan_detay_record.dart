import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class IlanDetayRecord extends FirestoreRecord {
  IlanDetayRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "price" field.
  double? _price;
  double get price => _price ?? 0.0;
  bool hasPrice() => _price != null;

  // "created_at" field.
  DateTime? _createdAt;
  DateTime? get createdAt => _createdAt;
  bool hasCreatedAt() => _createdAt != null;

  // "modified_at" field.
  DateTime? _modifiedAt;
  DateTime? get modifiedAt => _modifiedAt;
  bool hasModifiedAt() => _modifiedAt != null;

  // "on_sale" field.
  bool? _onSale;
  bool get onSale => _onSale ?? false;
  bool hasOnSale() => _onSale != null;

  // "sale_price" field.
  double? _salePrice;
  double get salePrice => _salePrice ?? 0.0;
  bool hasSalePrice() => _salePrice != null;

  void _initializeFields() {
    _price = castToType<double>(snapshotData['price']);
    _createdAt = snapshotData['created_at'] as DateTime?;
    _modifiedAt = snapshotData['modified_at'] as DateTime?;
    _onSale = snapshotData['on_sale'] as bool?;
    _salePrice = castToType<double>(snapshotData['sale_price']);
  }

  static CollectionReference get collection => FirebaseFirestore.instanceFor(
          app: Firebase.app(), databaseId: 'engelsizevim_bucket_region')
      .collection('ilanDetay');

  static Stream<IlanDetayRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => IlanDetayRecord.fromSnapshot(s));

  static Future<IlanDetayRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => IlanDetayRecord.fromSnapshot(s));

  static IlanDetayRecord fromSnapshot(DocumentSnapshot snapshot) =>
      IlanDetayRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static IlanDetayRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      IlanDetayRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'IlanDetayRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is IlanDetayRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createIlanDetayRecordData({
  double? price,
  DateTime? createdAt,
  DateTime? modifiedAt,
  bool? onSale,
  double? salePrice,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'price': price,
      'created_at': createdAt,
      'modified_at': modifiedAt,
      'on_sale': onSale,
      'sale_price': salePrice,
    }.withoutNulls,
  );

  return firestoreData;
}

class IlanDetayRecordDocumentEquality implements Equality<IlanDetayRecord> {
  const IlanDetayRecordDocumentEquality();

  @override
  bool equals(IlanDetayRecord? e1, IlanDetayRecord? e2) {
    return e1?.price == e2?.price &&
        e1?.createdAt == e2?.createdAt &&
        e1?.modifiedAt == e2?.modifiedAt &&
        e1?.onSale == e2?.onSale &&
        e1?.salePrice == e2?.salePrice;
  }

  @override
  int hash(IlanDetayRecord? e) => const ListEquality()
      .hash([e?.price, e?.createdAt, e?.modifiedAt, e?.onSale, e?.salePrice]);

  @override
  bool isValidKey(Object? o) => o is IlanDetayRecord;
}
