import 'dart:io';
import 'dart:math' as math;
import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';
import 'region_service.dart';
import 'uk_receipt_parser.dart';
import 'pl_receipt_parser.dart';
import 'eu_receipt_parser.dart';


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

  final UkReceiptParser _ukParser = UkReceiptParser();
  final PlReceiptParser _plParser = PlReceiptParser();
  final EuReceiptParser _euParser = EuReceiptParser();

  Future<ReceiptParseResult> scanReceipt(File imageFile) async {
    final inputImage = InputImage.fromFile(imageFile);
    final RecognizedText recognizedText =
        await _textRecognizer.processImage(inputImage);

    final List<String> reconstructedRows =
        _reconstructVisualRows(recognizedText);
     
    final String fullText = recognizedText.text;

    final String parserMode = _detectParserRegion(fullText);
    

    switch (parserMode) {
      case 'PL':
        return _plParser.parse(reconstructedRows, fullText);
      case 'EU':
        return _euParser.parse(reconstructedRows, fullText);
      case 'UK':
      default:
        return _ukParser.parse(reconstructedRows, fullText);
    }
  }

  String _detectParserRegion(String rawText) {
    final String lower = rawText.toLowerCase();

    final bool hasPlMarkers = lower.contains('paragon fiskalny') ||
        lower.contains('sprzedaz opodatkowana') ||
        lower.contains('sprzedaż opodatkowana') ||
        lower.contains('suma pln') ||
        lower.contains('ptu ') ||
        lower.contains('nip:') ||
        lower.contains('nip ') ||
        lower.contains(' zł') ||
        lower.contains(' pln');
    if (hasPlMarkers) return 'PL';

    final bool hasUkMarkers = lower.contains('£') ||
        lower.contains('gbp') ||
        lower.contains('clubcard') ||
        lower.contains('nectar');
    if (hasUkMarkers) return 'UK';

    final bool hasEuMarkers = lower.contains('€') ||
        lower.contains('eur') ||
        lower.contains('totale') ||
        lower.contains('mwst') ||
        lower.contains('ust') ||
        lower.contains('iva') ||
        lower.contains('tva') ||
        lower.contains('summe') ||
        lower.contains('coperto') ||
        lower.contains('servizio') ||
        lower.contains('factura') ||
        lower.contains('importe');
    if (hasEuMarkers) return 'EU';

    final String sampleFormatted = RegionService.instance.formatAmount(1.0);
    if (sampleFormatted.contains('zł')) return 'PL';
    if (sampleFormatted.contains('€')) return 'EU';
    return 'UK';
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
            ((anchor.fontHeight + line.fontHeight) / 2) * 0.45;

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

  void dispose() {
    _textRecognizer.close();
  }
}