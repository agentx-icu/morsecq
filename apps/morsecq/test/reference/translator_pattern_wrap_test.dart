import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:morse_core/morse_core.dart';
import 'package:morsecq/ui/reference/morse_pattern_text.dart';

void main() {
  final pattern = MorseEncoder.toPattern('CQ CQ DE MORSECQ K <SK>');
  final groups = pattern.split(' ');

  for (final active in <int?>[null, 35]) {
    testWidgets('translator keeps whole Morse characters at mark $active', (
      tester,
    ) async {
      for (final width in [153.0, 77.0, 38.0]) {
        await tester.pumpWidget(
          MaterialApp(
            home: Align(
              alignment: Alignment.topLeft,
              child: SizedBox(
                width: width,
                child: MorsePatternText(
                  pattern,
                  activeMark: active,
                  wrapAtCharacterGaps: true,
                  style: const TextStyle(fontSize: 18),
                ),
              ),
            ),
          ),
        );
        final paragraphs = tester.renderObjectList<RenderParagraph>(
          find.descendant(
            of: find.byType(MorsePatternText).first,
            matching: find.byType(RichText),
          ),
        );
        final marks = <(String, Rect)>[];
        final highlighted = <int>[];
        var markIndex = 0;
        for (final paragraph in paragraphs) {
          final rendered = paragraph.text.toPlainText(
            includeSemanticsLabels: false,
          );
          for (var i = 0; i < rendered.length; i++) {
            if (![kDitGlyph, kDahGlyph, '/'].contains(rendered[i])) continue;
            final boxes = paragraph.getBoxesForSelection(
              TextSelection(baseOffset: i, extentOffset: i + 1),
            );
            final rect = MatrixUtils.transformRect(
              paragraph.getTransformTo(null),
              boxes.single.toRect(),
            );
            marks.add((rendered[i], rect));
            if (rendered[i] != '/') {
              final span = paragraph.text.getSpanForPosition(
                TextPosition(offset: i, affinity: TextAffinity.downstream),
              );
              if (span?.style?.backgroundColor != null) {
                highlighted.add(markIndex);
              }
              markIndex++;
            }
          }
        }
        var offset = 0;
        for (final group in groups) {
          final visible = marks.sublist(offset, offset + group.length);
          expect(visible.map((e) => e.$1).join(), displayMorsePattern(group));
          final firstY = visible.first.$2.center.dy;
          for (final (_, box) in visible) {
            expect(
              box.center.dy,
              closeTo(firstY, 0.1),
              reason: '$group split at width $width',
            );
            expect(box.left, greaterThanOrEqualTo(-0.5));
            expect(
              box.right,
              lessThanOrEqualTo(width + 1),
              reason: '$group clipped at width $width',
            );
          }
          offset += group.length;
        }
        expect(offset, marks.length);
        expect(highlighted, [?active]);
      }
    });
  }
  testWidgets('selection preserves the character and word separators', (
    tester,
  ) async {
    String? selected;
    await tester.pumpWidget(
      MaterialApp(
        home: SelectionArea(
          onSelectionChanged: (content) => selected = content?.plainText,
          child: Align(
            alignment: Alignment.topLeft,
            child: SizedBox(
              width: 110,
              child: MorsePatternText(pattern, wrapAtCharacterGaps: true),
            ),
          ),
        ),
      ),
    );
    tester
        .state<SelectableRegionState>(find.byType(SelectableRegion))
        .selectAll(SelectionChangedCause.keyboard);
    await tester.pump();
    expect(selected, displayMorsePattern(pattern));
  });
}
