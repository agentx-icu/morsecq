import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:morse_session/morse_session.dart';
import 'package:morse_trainer/morse_trainer.dart';
import 'package:morsecq/training/training_controller.dart';
import 'package:morsecq/training/training_doc_store.dart';

void main() {
  late Directory root;
  late TrainingController controller;
  late FileTrainingDocStore docs;

  setUp(() async {
    root = await Directory.systemTemp.createTemp('morsecq_document_recovery_');
    docs = FileTrainingDocStore.inDataDirectory(root.path);
    controller = TrainingController(
      progressStore: InMemoryTrainerStore(),
      settingsStore: InMemoryTrainingSettingsStore(),
      docs: docs,
    );
    await controller.load();
  });

  tearDown(() async {
    controller.dispose();
    await root.delete(recursive: true);
  });

  test(
    'a malformed recording index preserves the valid recovery copy',
    () async {
      final original = _recording('original');
      await controller.upsertAudioMaterial(original);
      final index = File(
        '${docs.directory.path}/${AudioMaterialStore.doc}.json',
      );
      final backup = File('${index.path}.bak');
      final good = await index.readAsString();
      await backup.writeAsString(good);
      final recording = File('${root.path}/${original.file}');
      await recording.parent.create(recursive: true);
      await recording.writeAsBytes([1, 2, 3]);
      const damaged = '{"v":1,"materials":"broken"}';
      await index.writeAsString(damaged);

      expect((await controller.loadAudioMaterials()).map((item) => item.id), [
        'original',
      ]);
      await controller.upsertAudioMaterial(_recording('new'));
      expect((await controller.loadAudioMaterials()).map((item) => item.id), [
        'original',
        'new',
      ]);
      expect(await backup.readAsString(), good);
      expect(await File('${index.path}.corrupt').readAsString(), damaged);
      expect(await recording.readAsBytes(), [1, 2, 3]);
    },
  );

  test('a malformed QSO draft restores the previous resumable turn', () async {
    final session = QsoSession.start(
      scenario: QsoScenario.shortExchange,
      seed: 11,
      local: const QsoStation(callsign: 'N0CALL', name: 'TEST', qth: 'TEST'),
      characterWpm: 20,
      effectiveWpm: 20,
    );
    await controller.saveQsoDraft(session, pendingText: 'CQ TEST');
    final draft = File('${docs.directory.path}/${QsoPractice.draftDoc}.json');
    final backup = File('${draft.path}.bak');
    final good = await draft.readAsString();
    await backup.writeAsString(good);
    await draft.writeAsString(jsonEncode({'session': 'broken'}));

    expect((await controller.loadQsoDraft())?.pendingText, 'CQ TEST');
    await controller.saveQsoDraft(session, pendingText: 'CQ UPDATED');
    expect((await controller.loadQsoDraft())?.pendingText, 'CQ UPDATED');
    expect(await backup.readAsString(), good);
  });

  test('discarding a QSO draft preserves a newer recovery copy', () async {
    await docs.directory.create(recursive: true);
    final draft = File('${docs.directory.path}/${QsoPractice.draftDoc}.json');
    final backup = File('${draft.path}.bak');
    const newer = '{"v":2,"session":"future format"}';
    await backup.writeAsString(newer);

    await expectLater(
      controller.discardQsoDraft(),
      throwsA(isA<UnsupportedDataVersion>()),
    );
    expect(await backup.readAsString(), newer);
  });
}

AudioMaterial _recording(String id) => AudioMaterial(
  id: id,
  title: 'Recording $id',
  file: 'media/recordings/$id.wav',
  originalName: '$id.wav',
  start: Duration.zero,
  end: const Duration(seconds: 1),
  sampleRate: 8000,
  channels: 1,
  createdAt: DateTime.utc(2026),
);
