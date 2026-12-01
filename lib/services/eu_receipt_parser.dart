import 'receipt_parser_service.dart';

class EuReceiptParser {
  static const List<String> _stopKeywords = [
    'totale',
    'total',
    'sub-total',
    'subtotal',
    'sub total',
    'summe',
    'gesamt',
    'zu zahlen',
    'importe',
    'base iva',
    'iva',
    'mwst',
    'ust',
    'tva',
    'resto',
    'cambio',
    'contanti',
    'efectivo',
    'tarjeta',
    'ec-karte',
    'karte',
    'barzahlung',
    'cgst',
    'sgst',
  ];

  static const List<String> _serviceKeywords = [
    'servizio',
    'coperto',
    'servicio',
    'service',
    'bedienung',
    'trinkgeld',
    'propina',
    'gratuity',
    'tip',
  ];

  static const List<String> _discountKeywords = [
    'sconto',
    'descuento',
    'rabatt',
    'remise',
    'discount',
    'promo',
    'coupon',
    'gutschein',
    'bono',
  ];

  static const List<String> _ignoredKeywords = [
    'gratis',
    'inv',
    'invitacion',
    'omaggio',
    'kostenlos',
    'mesa',
    'tavolo',
    'tisch',
    'camarero',
    'kellner',
    'operatore',
    'factura',
    'scontrino',
    'beleg',
    'quittung',
    'nif',
    'cif',
    'p iva',
    'ust-id',
    'visa',
    'mastercard',
    'contactless',
    'no ice',
    'no selection',
  ];

  ReceiptParseResult parse(List<String> reconstructedRows, String rawText) {
    final List<ParsedReceiptItem> items = [];
    double? detectedServiceCharge;

    final RegExp priceAtEndRegex = RegExp(
      r'(?:^|\s)([-−–—])?\s*(?:€|EUR)?\s*([-−–—])?\s*(\d{1,3}(?:[\s.]\d{3})+|\d+)[,.]\s*(\d{2})\d?\s*([-−–—])?\s*(?:€|EUR)?\s*[A-Za-z\*]?$',
      caseSensitive: false,
    );

    final RegExp multiplierOnlyRegex = RegExp(
      r'^\d+(?:[,.]\d+)?\s*(?:stk\.?|pz\.?|ud\.?|kg|g|l|ml)?\s*[xX\*×]\s*\d+(?:[,.]\d+)?(?:\s*(?:€|EUR))?$',
      caseSensitive: false,
    );

    final RegExp qtyUnitTailRegex = RegExp(
      r'\s+\d+(?:[,.]\d+)?\s*(?:stk\.?|pz\.?|ud\.?|kg|g|l|ml)?\s*[xX\*×]\s*\d{1,3}(?:[\s.]\d{3})*[,.]\d{2}\s*(?:€|EUR)?\s*$',
      caseSensitive: false,
    );

    String? pendingItemName;

    for (final String rawRow in reconstructedRows) {
      final String row = rawRow.trim();
      if (row.isEmpty) continue;

      if (multiplierOnlyRegex.hasMatch(row)) {
        continue;
      }

      final String normalizedRow = _normalizeEu(row);
      if (_matchesAnyKeyword(normalizedRow, _stopKeywords)) {
        break;
      }

      final Match? match = priceAtEndRegex.firstMatch(row);
      if (match == null) {
        final String candidate = _cleanItemName(row);
        final String normCandidate = _normalizeEu(candidate);
        final int letters = RegExp(r'[a-zA-Z]').allMatches(normCandidate).length;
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
      beforePrice = beforePrice.replaceFirst(qtyUnitTailRegex, '').trim();
      String itemName = _cleanItemName(beforePrice);

      if (itemName.isEmpty && pendingItemName != null) {
        itemName = pendingItemName;
      }
      pendingItemName = null;

      if (itemName.isEmpty || itemName.length < 2) continue;

      final String normalizedName = _normalizeEu(itemName);
      final int letterCount =
          RegExp(r'[a-zA-Z]').allMatches(normalizedName).length;
      if (letterCount < 2) continue;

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
        .replaceAll(RegExp(r'[\-\*\•\.\s€:]+$'), '')
        .replaceAll(RegExp(r'\s{2,}'), ' ')
        .trim();
  }

  String _normalizeEu(String text) {
    return text
        .toLowerCase()
        .replaceAll('ä', 'a')
        .replaceAll('ö', 'o')
        .replaceAll('ü', 'u')
        .replaceAll('ß', 'ss')
        .replaceAll('á', 'a')
        .replaceAll('é', 'e')
        .replaceAll('í', 'i')
        .replaceAll('ó', 'o')
        .replaceAll('ú', 'u')
        .replaceAll('ñ', 'n')
        .replaceAll('à', 'a')
        .replaceAll('è', 'e')
        .replaceAll('ì', 'i')
        .replaceAll('ò', 'o')
        .replaceAll('ù', 'u')
        .replaceAll('â', 'a')
        .replaceAll('ê', 'e')
        .replaceAll('î', 'i')
        .replaceAll('ô', 'o')
        .replaceAll('û', 'u')
        .replaceAll('ë', 'e')
        .replaceAll('ï', 'i')
        .replaceAll('ç', 'c')
        .replaceAll('œ', 'oe')
        .replaceAll('æ', 'ae')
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