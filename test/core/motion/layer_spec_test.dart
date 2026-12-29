import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:torcav/core/motion/layer_spec.dart';

void main() {
  const size = Size(400, 800);

  group('entering', () {
    test('starts a short way in from the trailing edge, as a card', () {
      final start = LayerSpec.entering(
        0,
        shown: 0,
        width: size.width,
        direction: 1,
        reduced: false,
      );
      expect(start.offset.dx, closeTo(400 * LayerSpec.enterShift, 0.001));
      expect(start.opacity, 0);
      expect(start.radius, LayerSpec.cardRadius);
    });

    test('comes from the left in right-to-left layouts', () {
      final start = LayerSpec.entering(
        0,
        shown: 0,
        width: size.width,
        direction: -1,
        reduced: false,
      );
      expect(start.offset.dx, lessThan(0));
    });

    test('lands exactly at rest', () {
      final end = LayerSpec.entering(
        1,
        shown: 1,
        width: size.width,
        direction: 1,
        reduced: false,
      );
      expect(end, LayerSpec.identity);
    });

    test('with less motion asked for, only fades', () {
      final mid = LayerSpec.entering(
        0.3,
        shown: 0.5,
        width: size.width,
        direction: 1,
        reduced: true,
      );
      expect(mid, const LayerSpec(opacity: 0.5));
    });
  });

  group('covered', () {
    test('is untouched when nothing covers it', () {
      expect(LayerSpec.covered(0, reduced: false), LayerSpec.identity);
    });

    test('settles back as a smaller, rounded, dimmed card', () {
      final covered = LayerSpec.covered(1, reduced: false);
      expect(covered.scale, closeTo(1 - LayerSpec.coveredShrink, 0.0001));
      expect(covered.radius, LayerSpec.cardRadius);
      expect(covered.dim, 1);
      expect(covered.opacity, 1);
    });

    test('does not move at all with less motion asked for', () {
      expect(LayerSpec.covered(1, reduced: true), LayerSpec.identity);
    });
  });

  group('lifted by a back gesture', () {
    test('becomes a card at once and shrinks to 90 % at full drag', () {
      final early = LayerSpec.lifted(
        0.12,
        size: size,
        edge: 1,
        dy: 0,
        reduced: false,
      );
      expect(early.radius, LayerSpec.cardRadius);
      expect(early.shadow, 1);

      final full = LayerSpec.lifted(
        1,
        size: size,
        edge: 1,
        dy: 0,
        reduced: false,
      );
      expect(full.scale, closeTo(0.9, 0.0001));
    });

    test('drifts the way the finger moves', () {
      LayerSpec at(double edge) =>
          LayerSpec.lifted(0.5, size: size, edge: edge, dy: 12, reduced: false);
      expect(at(1).offset.dx, greaterThan(0));
      expect(at(-1).offset.dx, lessThan(0));
      expect(at(1).offset.dy, 12);
    });

    test('is the page itself before the finger moves', () {
      final rest = LayerSpec.lifted(
        0,
        size: size,
        edge: 1,
        dy: 0,
        reduced: false,
      );
      expect(rest, LayerSpec.identity);
    });

    test('fades through instead of moving with less motion asked for', () {
      final mid = LayerSpec.lifted(
        0.4,
        size: size,
        edge: 1,
        dy: 30,
        reduced: true,
      );
      expect(mid.opacity, closeTo(0.6, 0.0001));
      expect(mid.offset, Offset.zero);
      expect(mid.scale, 1);
      expect(mid.radius, 0);
    });
  });

  group('dismissed after the gesture commits', () {
    test('picks up exactly where the finger let go', () {
      const progress = 0.55;
      final lifted = LayerSpec.lifted(
        progress,
        size: size,
        edge: 1,
        dy: 8,
        reduced: false,
      );
      final start = LayerSpec.dismissed(
        progress,
        0,
        size: size,
        edge: 1,
        dy: 8,
        reduced: false,
      );
      expect(start, lifted);
    });

    test('carries on the way the finger went, and is gone at the end', () {
      final start = LayerSpec.dismissed(
        0.5,
        0,
        size: size,
        edge: -1,
        dy: 0,
        reduced: false,
      );
      final mid = LayerSpec.dismissed(
        0.5,
        0.5,
        size: size,
        edge: -1,
        dy: 0,
        reduced: false,
      );
      final end = LayerSpec.dismissed(
        0.5,
        1,
        size: size,
        edge: -1,
        dy: 0,
        reduced: false,
      );
      expect(mid.offset.dx, lessThan(start.offset.dx));
      expect(mid.scale, lessThan(start.scale));
      expect(end.opacity, 0);
    });

    test('with less motion asked for, continues the fade-through', () {
      final start = LayerSpec.dismissed(
        0.4,
        0,
        size: size,
        edge: 1,
        dy: 0,
        reduced: true,
      );
      expect(start.opacity, closeTo(0.6, 0.0001));
      expect(start.offset, Offset.zero);
    });
  });

  test('combining poses stacks movement and keeps the strongest look', () {
    const a = LayerSpec(opacity: 0.5, offset: Offset(10, 0), radius: 4);
    const b = LayerSpec(scale: 0.9, offset: Offset(0, 5), radius: 20, dim: 1);
    final both = a.combine(b);
    expect(both.opacity, 0.5);
    expect(both.offset, const Offset(10, 5));
    expect(both.scale, 0.9);
    expect(both.radius, 20);
    expect(both.dim, 1);
  });
}
