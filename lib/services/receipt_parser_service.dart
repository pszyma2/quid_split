import 'dart:io';
import 'dart:math' as math;
import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';

class ParsedReceiptItem {
  final String name;
  final double price;

  const ParsedReceiptItem({
    required this.name,
    required this.price,
  });
}

class ReceiptParseResult {
  final List<ParsedReceiptItem> items;
  final double? detectedServiceCharge;
  final String rawText;

  const ReceiptParseResult({
    required this.items,
    this.detectedServiceCharge,
    required this.rawText,
  });
}

class _OrientedTextLine {
  final String text;
  final double readingX;
  final double readingY;
  final double fontHeight;

  const _OrientedTextLine({
    required this.text,
    required this.readingX,
    required this.readingY,
    required this.fontHeight,
  });
}

class ReceiptParserService {
  final TextRecognizer _textRecognizer = TextRecognizer(
    script: TextRecognitionScript.latin,
  );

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
    'suma',
    'razem',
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
    'rabat',
    'znizka',
    'promocja',
    'upust',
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
    'table',
    'guest',
    'server',
    'order',
    'check',
    'net',
    'gross',
    'rounding',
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

  Future<ReceiptParseResult> scanReceipt(File imageFile) async {
    final inputImage = InputImage.fromFile(imageFile);
    final RecognizedText recognizedText =
        await _textRecognizer.processImage(inputImage);

    final List<String> reconstructedRows = _reconstructVisualRows(recognizedText);
    final List<ParsedReceiptItem> items = [];
    double? detectedServiceCharge;
    bool reachedSubtotal = false;
    bool reachedFinalTotal = false;
    String? pendingItemName;

    final RegExp priceAtEndRegex = RegExp(
      r'([-−–—])?\s*\(?\s*(?:£|\$|€|GBP|PLN|zł|zl)?\s*([-−–—])?\s*(\d+[.,]\d{2})\s*\)?\s*([-−–—]|CR|cr)?\s*[A-Za-z\*]?$',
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
      rawText: recognizedText.text,
    );
  }

  List<String> _reconstructVisualRows(RecognizedText recognizedText) {
    final List<TextLine> rawLines = [];

    for (final TextBlock block in recognizedText.blocks) {
      for (final TextLine line in block.lines) {
        if (line.text.trim().isNotEmpty) {
          rawLines.add(line);
        }
      }
    }

    if (rawLines.isEmpty) return [];

    double sumDx = 0.0;
    double sumDy = 0.0;
    int vectorSamples = 0;

    for (final TextLine line in rawLines) {
      if (line.text.trim().length >= 3 && line.cornerPoints.length >= 2) {
        final double dx =
            (line.cornerPoints[1].x - line.cornerPoints[0].x).toDouble();
        final double dy =
            (line.cornerPoints[1].y - line.cornerPoints[0].y).toDouble();
        final double length = math.sqrt((dx * dx) + (dy * dy));
        if (length > 0) {
          sumDx += dx / length;
          sumDy += dy / length;
          vectorSamples++;
        }
      }
    }

    double ux = 1.0;
    double uy = 0.0;

    if (vectorSamples > 0) {
      final double totalLength = math.sqrt((sumDx * sumDx) + (sumDy * sumDy));
      if (totalLength > 0.001) {
        ux = sumDx / totalLength;
        uy = sumDy / totalLength;
      }
    } else {
      int tallLines = 0;
      int wideLines = 0;
      for (final TextLine line in rawLines) {
        if (line.text.trim().length >= 4) {
          if (line.boundingBox.height > line.boundingBox.width * 1.2) {
            tallLines++;
          } else {
            wideLines++;
          }
        }
      }
      if (tallLines > wideLines) {
        ux = 0.0;
        uy = -1.0;
      }
    }

    final bool isVerticalInRawBox = uy.abs() > ux.abs();
    final List<_OrientedTextLine> orientedLines = [];

    for (final TextLine line in rawLines) {
      final double centerX =
          line.boundingBox.left + (line.boundingBox.width / 2);
      final double centerY =
          line.boundingBox.top + (line.boundingBox.height / 2);

      final double readingX = (centerX * ux) + (centerY * uy);
      final double readingY = (centerX * (-uy)) + (centerY * ux);
      final double fontHeight = isVerticalInRawBox
          ? line.boundingBox.width
          : line.boundingBox.height;

      orientedLines.add(
        _OrientedTextLine(
          text: line.text.trim(),
          readingX: readingX,
          readingY: readingY,
          fontHeight: fontHeight > 0 ? fontHeight : 12.0,
        ),
      );
    }

    orientedLines.sort((a, b) => a.readingY.compareTo(b.readingY));

    final List<List<_OrientedTextLine>> groupedRows = [];

    for (final _OrientedTextLine line in orientedLines) {
      bool placed = false;

      for (final List<_OrientedTextLine> row in groupedRows) {
        final _OrientedTextLine anchor = row.first;
        final double tolerance =
            ((anchor.fontHeight + line.fontHeight) / 2) * 0.65;

        if ((line.readingY - anchor.readingY).abs() <= tolerance) {
          row.add(line);
          placed = true;
          break;
        }
      }

      if (!placed) {
        groupedRows.add([line]);
      }
    }

    final List<String> result = [];
    for (final List<_OrientedTextLine> row in groupedRows) {
      row.sort((a, b) => a.readingX.compareTo(b.readingX));
      final String joined = row.map((l) => l.text).join(' ');
      result.add(joined);
    }

    return result;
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
        .replaceAll('ż', 'z')
        .replaceAll('ź', 'z')
        .replaceAll('ń', 'n')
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

  void dispose() {
    _textRecognizer.close();
  }
}