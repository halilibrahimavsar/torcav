import 'package:barcode/barcode.dart';
import 'package:flutter/material.dart';

/// Renders [data] as a QR code with a quiet zone on a white tile — cameras
/// need dark-on-light regardless of the app theme.
class QrCodeView extends StatelessWidget {
  final String data;
  final double size;

  const QrCodeView({super.key, required this.data, this.size = 240});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: EdgeInsets.all(size * 0.06),
      child: CustomPaint(size: Size.square(size), painter: _QrPainter(data)),
    );
  }
}

class _QrPainter extends CustomPainter {
  final String data;
  _QrPainter(this.data);

  static final _qr = Barcode.qrCode(
    errorCorrectLevel: BarcodeQRCorrectionLevel.medium,
  );

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = Colors.black;
    for (final element in _qr.make(
      data,
      width: size.width,
      height: size.height,
    )) {
      if (element is BarcodeBar && element.black) {
        // Half-pixel overlap hides hairline seams between modules.
        canvas.drawRect(
          Rect.fromLTWH(
            element.left,
            element.top,
            element.width + 0.5,
            element.height + 0.5,
          ),
          paint,
        );
      }
    }
  }

  @override
  bool shouldRepaint(_QrPainter oldDelegate) => oldDelegate.data != data;
}
