import 'dart:math' as math;
import 'package:flutter/material.dart';

class LocationMarkerBorder extends ShapeBorder {
  final BorderSide side;
  final double pointerHeight;
  final double pointerWidth;
  final BorderRadiusGeometry borderRadius;

  const LocationMarkerBorder({
    this.side = BorderSide.none,
    this.pointerHeight = 16.0,
    this.pointerWidth = 24.0,
    this.borderRadius = const BorderRadius.all(Radius.circular(12.0)),
  });

  @override
  EdgeInsetsGeometry get dimensions => EdgeInsets.only(bottom: pointerHeight);

  @override
  ShapeBorder scale(double t) => LocationMarkerBorder(
        side: side.scale(t),
        pointerHeight: pointerHeight * t,
        pointerWidth: pointerWidth * t,
        borderRadius: borderRadius,
      );

  @override
  Path getOuterPath(Rect rect, {TextDirection? textDirection}) {
    // Protect against extremely large rects by clamping pointerHeight.
    final double maxPointer =
        rect.height * 0.5; // pointer can't be more than half the height
    final double ph = math.min(pointerHeight, maxPointer);

    // headHeight is the rounded-rect area (top), pointer sits below it.
    final double headHeight = rect.height - ph;
    final Rect headRect =
        Rect.fromLTWH(rect.left, rect.top, rect.width, headHeight);

    final RRect rrect = borderRadius.resolve(textDirection).toRRect(headRect);
    final Path path = Path()..addRRect(rrect);

    // triangle base is aligned to bottom of headRect, triangle tip is headHeight + ph
    final double cx = rect.left + rect.width / 2;
    final double halfW = math.min(pointerWidth / 2, rect.width / 2);
    final Offset p1 = Offset(cx - halfW, headHeight);
    final Offset p2 = Offset(cx, headHeight + ph);
    final Offset p3 = Offset(cx + halfW, headHeight);

    // add triangle
    path.moveTo(p1.dx, p1.dy);
    path.lineTo(p2.dx, p2.dy);
    path.lineTo(p3.dx, p3.dy);
    path.close();

    return path;
  }

  @override
  void paint(Canvas canvas, Rect rect, {TextDirection? textDirection}) {
    if (side == BorderSide.none) return;
    final Paint paint = side.toPaint()..style = PaintingStyle.stroke;
    canvas.drawPath(getOuterPath(rect, textDirection: textDirection), paint);
  }

  @override
  Path getInnerPath(Rect rect, {TextDirection? textDirection}) =>
      getOuterPath(rect.deflate(side.width), textDirection: textDirection);

  @override
  bool get preferPaintInterior => false;
}
