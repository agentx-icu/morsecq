import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:morsecq/i18n/key_value_store.dart';

void main() {
  test('malformed preferences use and preserve the valid backup', () async {
    final root = await Directory.systemTemp.createTemp('morsecq_preferences_');
    addTearDown(() => root.delete(recursive: true));
    final file = File('${root.path}/settings.json');
    final backup = File('${file.path}.bak');
    const valid = '{"locale":"zh","other":"previous"}';
    const damaged = '{"locale":42,"other":"incomplete"}';
    await backup.writeAsString(valid);
    await file.writeAsString(damaged);

    final settings = await JsonFileKeyValueStore.open(file);
    expect(settings.getString('locale'), 'zh');
    expect(settings.getString('other'), 'previous');
    await settings.setString('new-choice', 'on');

    expect(await backup.readAsString(), valid);
    expect(await File('${file.path}.corrupt').readAsString(), damaged);
    final reopened = await JsonFileKeyValueStore.open(file);
    expect(reopened.getString('locale'), 'zh');
    expect(reopened.getString('new-choice'), 'on');
  });
}
