import 'receipt_parser_service.dart';

class PlReceiptParser {
  static const List<String> _stopKeywords = [
    'sprzedaz',
    'sprzed ',
    'opodatk',
    'zwolniona',
    'ptu',
    'suma pln',
    'suma',
    'razem',
    'do zaplaty',
    'karta',
    'gotowka',
    'reszta',
    'platnosc',
    'rozliczenie',
    'podsumowanie',
    'wartosc netto',
    'wartosc brutto',
  ];

  static const List<String> _serviceKeywords = [
    'serwis',
    'seruis',
    'obsluga',
    'napiwek',
    'service',
  ];

  static const List<String> _discountKeywords = [
    'rabat',
    'opust',
    'upust',
    'znizka',
    'promocja',
    'bon',
    'kupon',
    'karta stalego',
    'gratis',
  ];

  static const List<String> _ignoredKeywords = [
    'nip',
    'paragon',
    'fiskalny',
    'kasjer',
    'kasa',
    'stolik',
    'kelner',
    'wydruk',
    'numer',
    'nr sys',
    'data',
    'godz',
    'vat',
    'netto',
    'brutto',
    'zaokraglenie',
    'blik',
    'visa',
    'mastercard',
    'terminal',
  ];

  ReceiptParseResult parse(List<String> reconstructedRows, String rawText) {
    final List<ParsedReceiptItem> items = [];
    double? detectedServiceCharge;

    final RegExp priceAtEndRegex = RegExp(
      r'(?:^|\s)([-−–—])?\s*(?:PLN|zł|zl)?\s*([-−–—])?\s*(\d{1,3}(?:[\s.]\d{3})+|\d+)[,.]\s*(\d{2})\d?\s*([-−–—])?\s*(?:PLN|zł|zl)?\s*[A-Za-z\*]?$',
      caseSensitive: false,
    );

    final RegExp qtyUnitTailRegex = RegExp(
      r'\s*\d+(?:[,.]\d+)?\s*(?:szt\.?|kg|g|l|ml|op\.?)?\s*(?:[xX\*×]\s*\d{1,3}(?:[\s.]\d{3})*(?:[,.]\s*\d{1,2})?)?\s*$',
      caseSensitive: false,
    );

    final RegExp pureQtyUnitRegex = RegExp(
      r'^\d+(?:[,.]\d+)?\s*(?:szt\.?|kg|g|l|ml|op\.?)?\s*[xX\*×]\s*\d+(?:[,.]\s*\d+)?$',
      caseSensitive: false,
    );

    String? pendingItemName;

    for (final String rawRow in reconstructedRows) {
      final String row = rawRow.trim();
      if (row.isEmpty) continue;

      final String normalizedRow = _normalizePolish(row);

      if (_matchesAnyKeyword(normalizedRow, _stopKeywords)) {
        break;
      }

      if (pureQtyUnitRegex.hasMatch(row)) {
        continue;
      }

      final Match? match = priceAtEndRegex.firstMatch(row);
      if (match == null) {
        final String candidate = _cleanItemName(row);
        final String normCandidate = _normalizePolish(candidate);
        final int letters =
            RegExp(r'[a-zA-ZąćęłńóśźżĄĆĘŁŃÓŚŹŻ]').allMatches(candidate).length;
        final bool isNoise = candidate.contains('@') ||
            candidate.toLowerCase().contains('www.') ||
            _matchesAnyKeyword(normCandidate, _ignoredKeywords);

        if (candidate.length >= 2 && letters >= 2 && !isNoise) {
          pendingItemName = candidate;
        } else {
          pendingItemName = null;
        }
        continue;
      }

      final String integerPart =
          match.group(3)!.replaceAll(RegExp(r'[\s.]'), '');
      final String decimalPart = match.group(4)!;
      final double? parsedMagnitude =
          double.tryParse('$integerPart.$decimalPart');

      if (parsedMagnitude == null || parsedMagnitude <= 0) {
        pendingItemName = null;
        continue;
      }

      final bool hasNegativeMarker = match.group(1) != null ||
          match.group(2) != null ||
          match.group(5) != null;

      String beforePrice = row.substring(0, match.start).trim();
      beforePrice = beforePrice.replaceAll(qtyUnitTailRegex, '').trim();
      String itemName = _cleanItemName(beforePrice);

      if (itemName.isEmpty && pendingItemName != null) {
        itemName = pendingItemName;
      }
      pendingItemName = null;

      if (itemName.isEmpty || itemName.length < 2) continue;

      final int letterCount =
          RegExp(r'[a-zA-ZąćęłńóśźżĄĆĘŁŃÓŚŹŻ]').allMatches(itemName).length;
      if (letterCount < 2) continue;

      final String normalizedName = _normalizePolish(itemName);

      if (_matchesAnyKeyword(normalizedName, _stopKeywords)) {
        break;
      }

      if (_matchesAnyKeyword(normalizedName, _serviceKeywords)) {
        detectedServiceCharge ??= parsedMagnitude.abs();
        continue;
      }

      final bool isDiscount = hasNegativeMarker ||
          _matchesAnyKeyword(normalizedName, _discountKeywords);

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
        .replaceAll(RegExp(r'\b\d+(?:[,.]\d+)?\s*szt\.?\b', caseSensitive: false), '')
        .replaceAll(RegExp(r'[xX\*×]\s*\d+(?:[,.]\s*\d*)?$', caseSensitive: false), '')
        .replaceAll(RegExp(r'[\-\*\•\.\s:,]+$'), '')
        .replaceAll(RegExp(r'\s{2,}'), ' ')
        .trim();
  }

  String _normalizePolish(String text) {
    return text
        .toLowerCase()
        .replaceAll('0', 'o')
        .replaceAll('1', 'i')
        .replaceAll('5', 's')
        .replaceAll('8', 'b')
        .replaceAll('ą', 'a')
        .replaceAll('ć', 'c')
        .replaceAll('ę', 'e')
        .replaceAll('ł', 'l')
        .replaceAll('ń', 'n')
        .replaceAll('ó', 'o')
        .replaceAll('ś', 's')
        .replaceAll('ź', 'z')
        .replaceAll('ż', 'z')
        .replaceAll(RegExp(r'[^a-z\s\-]'), ' ')
        .replaceAll(RegExp(r'\s{2,}'), ' ')
        .trim();
  }

  bool _matchesAnyKeyword(String text, List<String> keywords) {
    for (final String keyword in keywords) {
      if (text.contains(keyword)) {
        return true;
      }
    }
    return false;
  }
}