import 'package:cloud_firestore/cloud_firestore.dart';

class LiveBillItem {
  final String id;
  final String name;
  final double price;
  final List<String> assignedTo;
  final String receiptLabel;
  final String paidBy;

  const LiveBillItem({
    required this.id,
    required this.name,
    required this.price,
    required this.assignedTo,
    this.receiptLabel = 'Receipt 1',
    this.paidBy = '',
  });

  LiveBillItem copyWith({
    String? id,
    String? name,
    double? price,
    List<String>? assignedTo,
    String? receiptLabel,
    String? paidBy,
  }) {
    return LiveBillItem(
      id: id ?? this.id,
      name: name ?? this.name,
      price: price ?? this.price,
      assignedTo: assignedTo ?? List<String>.from(this.assignedTo),
      receiptLabel: receiptLabel ?? this.receiptLabel,
      paidBy: paidBy ?? this.paidBy,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'price': price,
      'assignedTo': assignedTo,
      'receiptLabel': receiptLabel,
      'paidBy': paidBy,
    };
  }

  factory LiveBillItem.fromMap(Map<String, dynamic> map, {String defaultPayer = ''}) {
    final rawPaidBy = (map['paidBy'] ?? '').toString().trim();
    return LiveBillItem(
      id: (map['id'] ?? '').toString(),
      name: (map['name'] ?? '').toString(),
      price: (map['price'] is num) ? (map['price'] as num).toDouble() : 0.0,
      assignedTo: (map['assignedTo'] as List<dynamic>? ?? const [])
          .map((e) => e.toString())
          .toList(),
      receiptLabel: (map['receiptLabel'] ?? 'Receipt 1').toString(),
      paidBy: rawPaidBy.isNotEmpty ? rawPaidBy : defaultPayer,
    );
  }
}

class LiveBillTransfer {
  final String from;
  final String to;
  final double amount;

  const LiveBillTransfer({
    required this.from,
    required this.to,
    required this.amount,
  });

  String get key => '$from->$to';
}

class LiveBillSession {
  final String code;
  final String title;
  final String currencyCode;
  final String regionCode;
  final String hostUid;
  final String hostName;
  final String hostSortCode;
  final String hostAccountNumber;
  final String hostBlikPhone;
  final String hostPlAccountNumber;
  final String hostIban;
  final String hostIbanName;
  final String hostPaymentLink;
  final List<String> people;
  final List<String> settledTransferKeys;
  final List<LiveBillItem> items;
  final double tipPercent;
  final bool useCustomTipAmount;
  final double customTipAmount;
  final int receiptCount;
  final bool isClosed;
  final DateTime createdAt;
  final DateTime expiresAt;

  const LiveBillSession({
    required this.code,
    required this.title,
    this.currencyCode = 'GBP',
    this.regionCode = 'UK',
    required this.hostUid,
    required this.hostName,
    required this.hostSortCode,
    required this.hostAccountNumber,
    this.hostBlikPhone = '',
    this.hostPlAccountNumber = '',
    this.hostIban = '',
    this.hostIbanName = '',
    required this.hostPaymentLink,
    required this.people,
    required this.settledTransferKeys,
    required this.items,
    required this.tipPercent,
    required this.useCustomTipAmount,
    required this.customTipAmount,
    required this.receiptCount,
    required this.isClosed,
    required this.createdAt,
    required this.expiresAt,
  });

  double get itemsSubtotal {
    return items.fold(0.0, (acc, item) => acc + item.price);
  }

  double get totalTip {
    if (useCustomTipAmount) {
      return customTipAmount;
    }
    if (itemsSubtotal <= 0) {
      return 0.0;
    }
    return itemsSubtotal * (tipPercent / 100.0);
  }

  double get grandTotal => itemsSubtotal + totalTip;

  bool get hasUnassignedItems {
    return items.any((item) => item.assignedTo.isEmpty);
  }

  double get unassignedTotal {
    return items
        .where((item) => item.assignedTo.isEmpty)
        .fold(0.0, (acc, item) => acc + item.price);
  }

  double get assignedSubtotal {
    return items
        .where((item) => item.assignedTo.isNotEmpty)
        .fold(0.0, (acc, item) => acc + item.price);
  }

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
    final double assigned = assignedSubtotal;
    final double personSubtotal = personItemsSubtotal(person);
    if (assigned <= 0 || totalTip <= 0) {
      return 0.0;
    }
    return totalTip * (personSubtotal / assigned);
  }

  double personGrandTotal(String person) {
    return personItemsSubtotal(person) + personProportionalTip(person);
  }

  double personPaidItemsSubtotal(String person) {
    double total = 0.0;
    for (final item in items) {
      if (item.assignedTo.isEmpty) continue;
      final String payer = item.paidBy.isNotEmpty ? item.paidBy : hostName;
      if (payer == person) {
        total += item.price;
      }
    }
    return total;
  }

  double personPaidTotal(String person) {
    final double paidItems = personPaidItemsSubtotal(person);
    final double assigned = assignedSubtotal;
    if (assigned <= 0 || totalTip <= 0) {
      return paidItems;
    }
    final double paidTip = totalTip * (paidItems / assigned);
    return paidItems + paidTip;
  }

  double personNetBalance(String person) {
    return personPaidTotal(person) - personGrandTotal(person);
  }

  List<LiveBillTransfer> calculateSettlements() {
    final List<MapEntry<String, double>> debtors = [];
    final List<MapEntry<String, double>> creditors = [];

    for (final person in people) {
      final double balance = personNetBalance(person);
      if (balance < -0.005) {
        debtors.add(MapEntry(person, -balance));
      } else if (balance > 0.005) {
        creditors.add(MapEntry(person, balance));
      }
    }

    debtors.sort((a, b) => b.value.compareTo(a.value));
    creditors.sort((a, b) => b.value.compareTo(a.value));

    final List<LiveBillTransfer> transfers = [];
    int i = 0;
    int j = 0;

    while (i < debtors.length && j < creditors.length) {
      final debtor = debtors[i];
      final creditor = creditors[j];
      final double amount = debtor.value < creditor.value ? debtor.value : creditor.value;

      if (amount >= 0.01) {
        transfers.add(
          LiveBillTransfer(
            from: debtor.key,
            to: creditor.key,
            amount: amount,
          ),
        );
      }

      final double remainingDebt = debtor.value - amount;
      final double remainingCredit = creditor.value - amount;

      if (remainingDebt < 0.005) {
        i++;
      } else {
        debtors[i] = MapEntry(debtor.key, remainingDebt);
      }

      if (remainingCredit < 0.005) {
        j++;
      } else {
        creditors[j] = MapEntry(creditor.key, remainingCredit);
      }
    }

    return transfers;
  }

  Map<String, dynamic> toMap() {
    return {
      'code': code,
      'title': title,
      'currencyCode': currencyCode,
      'regionCode': regionCode,
      'hostUid': hostUid,
      'hostName': hostName,
      'hostSortCode': hostSortCode,
      'hostAccountNumber': hostAccountNumber,
      'hostBlikPhone': hostBlikPhone,
      'hostPlAccountNumber': hostPlAccountNumber,
      'hostIban': hostIban,
      'hostIbanName': hostIbanName,
      'hostPaymentLink': hostPaymentLink,
      'people': people,
      'settledTransferKeys': settledTransferKeys,
      'items': items.map((e) => e.toMap()).toList(),
      'tipPercent': tipPercent,
      'useCustomTipAmount': useCustomTipAmount,
      'customTipAmount': customTipAmount,
      'receiptCount': receiptCount,
      'isClosed': isClosed,
      'createdAt': Timestamp.fromDate(createdAt),
      'expiresAt': Timestamp.fromDate(expiresAt),
    };
  }

  factory LiveBillSession.fromDocument(DocumentSnapshot<Map<String, dynamic>> doc) {
    final data = doc.data() ?? const <String, dynamic>{};
    final createdTs = data['createdAt'];
    final expiresTs = data['expiresAt'];
    final String parsedHostName = (data['hostName'] ?? 'Host').toString();

    return LiveBillSession(
      code: (data['code'] ?? doc.id).toString(),
      title: (data['title'] ?? 'Live Bill').toString(),
      currencyCode: (data['currencyCode'] ?? 'GBP').toString(),
      regionCode: (data['regionCode'] ?? 'UK').toString(),
      hostUid: (data['hostUid'] ?? '').toString(),
      hostName: parsedHostName,
      hostSortCode: (data['hostSortCode'] ?? '').toString(),
      hostAccountNumber: (data['hostAccountNumber'] ?? '').toString(),
      hostBlikPhone: (data['hostBlikPhone'] ?? '').toString(),
      hostPlAccountNumber: (data['hostPlAccountNumber'] ?? '').toString(),
      hostIban: (data['hostIban'] ?? '').toString(),
      hostIbanName: (data['hostIbanName'] ?? '').toString(),
      hostPaymentLink: (data['hostPaymentLink'] ?? '').toString(),
      people: (data['people'] as List<dynamic>? ?? const [])
          .map((e) => e.toString())
          .toList(),
      settledTransferKeys: (data['settledTransferKeys'] as List<dynamic>? ?? const [])
          .map((e) => e.toString())
          .toList(),
      items: (data['items'] as List<dynamic>? ?? const [])
          .whereType<Map<String, dynamic>>()
          .map((m) => LiveBillItem.fromMap(m, defaultPayer: parsedHostName))
          .toList(),
      tipPercent: (data['tipPercent'] is num)
          ? (data['tipPercent'] as num).toDouble()
          : 0.0,
      useCustomTipAmount: data['useCustomTipAmount'] == true,
      customTipAmount: (data['customTipAmount'] is num)
          ? (data['customTipAmount'] as num).toDouble()
          : 0.0,
      receiptCount: (data['receiptCount'] is num)
          ? (data['receiptCount'] as num).toInt()
          : 1,
      isClosed: data['isClosed'] == true,
      createdAt: createdTs is Timestamp ? createdTs.toDate() : DateTime.now(),
      expiresAt: expiresTs is Timestamp
          ? expiresTs.toDate()
          : DateTime.now().add(const Duration(hours: 24)),
    );
  }
}