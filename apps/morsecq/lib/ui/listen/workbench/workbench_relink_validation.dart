part of 'workbench_controller.dart';

typedef RelinkFormatDifference = ({List<int> expected, int actual});

/// Differences between a replacement WAV and the selections that share it.
final class RecordingRelinkMismatch implements Exception {
  const RecordingRelinkMismatch({
    required this.duration,
    required this.sampleRate,
    required this.channels,
  });

  final ({Duration minimum, Duration actual})? duration;
  final RelinkFormatDifference? sampleRate;
  final RelinkFormatDifference? channels;
}

void _validateRelink(WavInfo info, List<AudioMaterial> selections) {
  final requiredEnd = selections
      .map((saved) => saved.end)
      .reduce((a, b) => a >= b ? a : b);
  RelinkFormatDifference? difference(Iterable<int> savedFormats, int actual) {
    // Earlier versions stored zero when the original format was unknown.
    final expected = savedFormats.where((value) => value > 0).toSet();
    if (expected.every((value) => value == actual)) return null;
    return (
      expected: List.unmodifiable(expected.toList()..sort()),
      actual: actual,
    );
  }

  final duration = info.duration < requiredEnd
      ? (minimum: requiredEnd, actual: info.duration)
      : null;
  final sampleRate = difference(
    selections.map((saved) => saved.sampleRate),
    info.sampleRate,
  );
  final channels = difference(
    selections.map((saved) => saved.channels),
    info.channels,
  );
  if (duration != null || sampleRate != null || channels != null) {
    throw RecordingRelinkMismatch(
      duration: duration,
      sampleRate: sampleRate,
      channels: channels,
    );
  }
}
