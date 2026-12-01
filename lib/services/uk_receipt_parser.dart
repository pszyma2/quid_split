import 'receipt_parser_service.dart';

class UkReceiptParser {
  static const List<String> _subtotalKeywords = [
    'subtotal',
    'sub-total',
    'sub total',
  ];

  static const List<String> _finalTotalKeywords = [
    'total',
    'amount due',
    'balance due',
    'to pay',
  ];

  static const List<String> _discountKeywords = [
    'discount',
    'saving',
    'savings',
    'clubcard',
    'nectar',
    'voucher',
    'promo',
    'coupon',
    'offer',
    'meal deal',
    'reduction',
  ];

  static const List<String> _ignoredKeywords = [
    'vat',
    'tax',
    'change',
    'cash',
    'card',
    'visa',
    'mastercard',
    'amex',
    'contactless',
    'apple pay',
    'google pay',
    'balance',
    'tender',
    'paid',
    'payment',
    'auth code',
    'merchant',
    'receipt',
    'table no',
    'guests',
    'guest count',
    'guest check',
    'server',
    'order no',
    'check',
    'net',
    'gross',
    'rounding',
    'cgst',
    'sgst',
  ];

  static const List<String> _serviceChargeKeywords = [
    'service charge',
    'service',
    'gratuity',
    'tip',
    'optional service',
    'charge',
    'charga',
  ];

  ReceiptParseResult parse(List<String> reconstructedRows, String rawText) {
    final List<ParsedReceiptItem> items = [];
    double? detectedServiceCharge;
    bool reachedSubtotal = false;
    bool reachedFinalTotal = false;
    String? pendingItemName;

    final RegExp priceAtEndRegex = RegExp(
      r'(?:^|\s)([-−–—])?\s*\(?\s*(?:£|\$|GBP)?\s*([-−–—])?\s*(\d+[.,]\d{2})\s*\)?\s*([-−–—]|CR|cr)?\s*[A-Za-z\*]?$',
    );

    for (final String rawRow in reconstructedRows) {
      final String row = rawRow.trim();
      if (row.isEmpty) continue;

      final Match? match = priceAtEndRegex.firstMatch(row);
      if (match == null) {
        if (!reachedSubtotal && !reachedFinalTotal) {
          final String candidate = _cleanItemName(row);
          final int candidateLetters =
              RegExp(r'[a-zA-Z]').allMatches(candidate).length;
          final String lowerCandidate = candidate.toLowerCase();
          final bool isNoise = lowerCandidate.contains('@') ||
              lowerCandidate.contains('www.') ||
              lowerCandidate.contains('http');

          if (candidate.length >= 2 && candidateLetters >= 2 && !isNoise) {
            pendingItemName = candidate;
          } else {
            pendingItemName = null;
          }
        }
        continue;
      }

      final String rawPrice = match.group(3)!.replaceAll(',', '.');
      final double? parsedMagnitude = double.tryParse(rawPrice);
      if (parsedMagnitude == null || parsedMagnitude == 0) {
        pendingItemName = null;
        continue;
      }

      final String matchedSegment = match.group(0) ?? '';
      final bool hasNegativeMarker = match.group(1) != null ||
          match.group(2) != null ||
          match.group(4) != null ||
          (matchedSegment.contains('(') && matchedSegment.contains(')'));

      String itemName = row.substring(0, match.start).trim();
      itemName = _cleanItemName(itemName);

      if (itemName.isEmpty && pendingItemName != null) {
        itemName = pendingItemName;
      }
      pendingItemName = null;

      if (itemName.isEmpty || itemName.length < 2) continue;

      final int letterCount =
          RegExp(r'[a-zA-Z]').allMatches(itemName).length;
      if (letterCount < 2) continue;

      final String normalizedName = _normalizeOcrText(itemName);

      if (_matchesAnyKeyword(normalizedName, _serviceChargeKeywords)) {
        detectedServiceCharge ??= parsedMagnitude.abs();
        continue;
      }

      if (_matchesAnyKeyword(normalizedName, _subtotalKeywords)) {
        reachedSubtotal = true;
        continue;
      }

      if (_matchesAnyKeyword(normalizedName, _finalTotalKeywords)) {
        reachedFinalTotal = true;
        continue;
      }

      if (reachedFinalTotal) {
        continue;
      }

      final bool isDiscount = hasNegativeMarker ||
          _matchesAnyKeyword(normalizedName, _discountKeywords);

      if (reachedSubtotal && !isDiscount) {
        continue;
      }

      if (!isDiscount && _matchesAnyKeyword(normalizedName, _ignoredKeywords)) {
        continue;
      }

      final double finalPrice =
          isDiscount ? -parsedMagnitude.abs() : parsedMagnitude.abs();

      items.add(ParsedReceiptItem(name: itemName, price: finalPrice));
    }

    return ReceiptParseResult(
      items: items,
      detectedServiceCharge: detectedServiceCharge,
      rawText: rawText,
    );
  }

  String _cleanItemName(String raw) {
    return raw
        .replaceAll(RegExp(r'^[\-\*\•\.\s]+'), '')
        .replaceAll(RegExp(r'[\-\*\•\.\s£\$€:]+$'), '')
        .replaceAll(RegExp(r'\s{2,}'), ' ')
        .trim();
  }

  String _normalizeOcrText(String text) {
    return text
        .toLowerCase()
        .replaceAll('0', 'o')
        .replaceAll('1', 'i')
        .replaceAll('5', 's')
        .replaceAll('8', 'b')
        .replaceAll(RegExp(r'[^a-z\s\-]'), ' ')
        .replaceAll(RegExp(r'\s{2,}'), ' ')
        .trim();
  }

  bool _matchesAnyKeyword(String text, List<String> keywords) {
    for (final String keyword in keywords) {
      final RegExp pattern = RegExp(r'\b' + RegExp.escape(keyword) + r'\b');
      if (pattern.hasMatch(text)) {
        return true;
      }
    }
    return false;
  }
}