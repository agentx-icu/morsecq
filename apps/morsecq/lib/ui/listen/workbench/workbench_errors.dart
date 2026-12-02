import 'package:intl/intl.dart';
import 'package:morse_dsp/morse_dsp.dart';

import '../../../i18n/l10n_extension.dart';
import 'workbench_controller.dart';

/// Localised reason an import or open failed.
String workbenchFailureText(S s, WorkbenchController? c) =>
    switch (c?.failure) {
      WorkbenchFailure.missingFile => s.workbenchErrorMissing,
      WorkbenchFailure.mismatch => switch (c?.relinkMismatch) {
        final mismatch? => _relinkMismatchText(s, mismatch),
        null => s.workbenchRelinkMismatch,
      },
      WorkbenchFailure.io || null => s.workbenchErrorIo,
      WorkbenchFailure.format => switch (c?.wavError) {
        WavError.notRiff || WavError.notWave => s.workbenchErrorNotWav,
        WavError.unsupportedFormat ||
        WavError.unsupportedBitDepth => s.workbenchErrorFormat,
        WavError.unsupportedChannels => s.workbenchErrorChannels,
        WavError.unsupportedRate => s.workbenchErrorRate,
        WavError.tooLarge => s.workbenchErrorTooLarge,
        WavError.tooLong => s.workbenchErrorTooLong,
        WavError.missingFmt ||
        WavError.missingData ||
        WavError.truncated ||
        null => s.workbenchErrorDamaged,
      },
    };

String _relinkMismatchText(S s, RecordingRelinkMismatch mismatch) {
  final number = NumberFormat.decimalPattern(s.localeName)
    ..maximumFractionDigits = 6;
  String seconds(Duration duration) =>
      number.format(duration.inMicroseconds / Duration.microsecondsPerSecond);
  String expected(RelinkFormatDifference difference) =>
      difference.expected.map(number.format).join(' / ');
  return [
    if (mismatch.duration case final duration?)
      s.workbenchRelinkTooShort(
        seconds(duration.minimum),
        seconds(duration.actual),
      ),
    if (mismatch.sampleRate case final rate?)
      s.workbenchRelinkSampleRate(expected(rate), number.format(rate.actual)),
    if (mismatch.channels case final channels?)
      s.workbenchRelinkChannels(
        expected(channels),
        number.format(channels.actual),
      ),
  ].join('\n');
}
