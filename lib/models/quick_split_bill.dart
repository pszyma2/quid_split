import 'package:cloud_firestore/cloud_firestore.dart';

typedef JsonMap = Map<String, dynamic>;

class BillItem {
  final String id;
  String name;
  double price;
  Set<String> assignedTo;

  BillItem({
    required this.id,
    required this.name,
    required this.price,
    Set<String>? assignedTo,
  }) : assignedTo = assignedTo ?? <String>{};

  BillItem copy() {
    return BillItem(
      id: id,
      name: name,
      price: price,
      assignedTo: Set<String>.from(assignedTo),
    );
  }

  JsonMap toMap() {
    return {
      'id': id,
      'name': name,
      'price': price,
      'assignedTo': assignedTo.toList(),
    };
  }

  factory BillItem.fromMap(JsonMap map) {
    final rawAssigned = map['assignedTo'] as List<dynamic>? ?? [];
    return BillItem(
      id: (map['id'] ?? '').toString(),
      name: (map['name'] ?? 'Item').toString(),
      price: (map['price'] as num?)?.toDouble() ?? 0.0,
      assignedTo: rawAssigned.map((e) => e.toString()).toSet(),
    );
  }
}

class SavedQuickBill {
  final String id;
  final String title;
  final List<String> people;
  final Set<String> paidPeople;
  final List<BillItem> items;
  final double tipPercent;
  final bool useCustomTipAmount;
  final double customTipAmount;
  final String? liveSessionCode;
  final DateTime createdAt;
  final DateTime updatedAt;

  SavedQuickBill({
    required this.id,
    required this.title,
    required this.people,
    required this.paidPeople,
    required this.items,
    required this.tipPercent,
    required this.useCustomTipAmount,
    required this.customTipAmount,
    this.liveSessionCode,
    required this.createdAt,
    required this.updatedAt,
  });

  double get itemsSubtotal {
    return items.fold(0.0, (acc, item) => acc + item.price);
  }

  double get totalTip {
    if (useCustomTipAmount) {
      return customTipAmount;
    }
    return itemsSubtotal * (tipPercent / 100.0);
  }

  double get grandTotal => itemsSubtotal + totalTip;

  double personItemsSubtotal(String person) {
    double total = 0.0;
    for (final item in items) {
      if (item.assignedTo.contains(person) && item.assignedTo.isNotEmpty) {
        total += item.price / item.assignedTo.length;
      }
    }
    return total;
  }

  double personProportionalTip(String person) {
    final double assignedSubtotal = items
        .where((item) => item.assignedTo.isNotEmpty)
        .fold(0.0, (acc, item) => acc + item.price);

    if (assignedSubtotal <= 0 || totalTip <= 0) return 0.0;
    final double shareRatio = personItemsSubtotal(person) / assignedSubtotal;
    return totalTip * shareRatio;
  }

  double personGrandTotal(String person) {
    return personItemsSubtotal(person) + personProportionalTip(person);
  }

  List<String> get debtors {
    return people
        .where((person) => personGrandTotal(person) > 0.005)
        .toList();
  }

  int get paidDebtorsCount {
    return debtors.where((person) => paidPeople.contains(person)).length;
  }

  bool get isFullySettled {
    return debtors.isNotEmpty && paidDebtorsCount == debtors.length;
  }

  double get remainingUnpaidAmount {
    return debtors
        .where((person) => !paidPeople.contains(person))
        .fold(0.0, (acc, person) => acc + personGrandTotal(person));
  }

  JsonMap toFirestoreMap({required bool isNew}) {
    final map = <String, dynamic>{
      'title': title,
      'people': people,
      'paidPeople': paidPeople.toList(),
      'items': items.map((item) => item.toMap()).toList(),
      'tipPercent': tipPercent,
      'useCustomTipAmount': useCustomTipAmount,
      'customTipAmount': customTipAmount,
      'grandTotal': grandTotal,
      'updatedAt': FieldValue.serverTimestamp(),
    };

    if (liveSessionCode != null && liveSessionCode!.isNotEmpty) {
      map['liveSessionCode'] = liveSessionCode;
    }

    if (isNew) {
      map['createdAt'] = FieldValue.serverTimestamp();
    }

    return map;
  }

  factory SavedQuickBill.fromFirestore(DocumentSnapshot doc) {
    final rawData = doc.data();
    final JsonMap data = rawData is JsonMap ? rawData : {};
    final rawPeople = data['people'] as List<dynamic>? ?? [];
    final rawPaid = data['paidPeople'] as List<dynamic>? ?? [];
    final rawItems = data['items'] as List<dynamic>? ?? [];

    final createdTs = data['createdAt'] as Timestamp?;
    final updatedTs = data['updatedAt'] as Timestamp?;
    final now = DateTime.now();

    final peopleList = rawPeople
        .map((e) => e.toString())
        .where((name) => name.isNotEmpty && name != 'You')
        .toList();

    final List<BillItem> parsedItems = [];
    for (final rawItem in rawItems) {
      if (rawItem is JsonMap) {
        parsedItems.add(BillItem.fromMap(rawItem));
      }
    }

    final rawCode = (data['liveSessionCode'] ?? '').toString().trim();

    return SavedQuickBill(
      id: doc.id,
      title: (data['title'] ?? 'Saved Bill').toString(),
      people: peopleList,
      paidPeople: rawPaid.map((e) => e.toString()).toSet(),
      items: parsedItems,
      tipPercent: (data['tipPercent'] as num?)?.toDouble() ?? 0.0,
      useCustomTipAmount: data['useCustomTipAmount'] == true,
      customTipAmount: (data['customTipAmount'] as num?)?.toDouble() ?? 0.0,
      liveSessionCode: rawCode.isNotEmpty ? rawCode : null,
      createdAt: createdTs?.toDate() ?? now,
      updatedAt: updatedTs?.toDate() ?? createdTs?.toDate() ?? now,
    );
  }
}