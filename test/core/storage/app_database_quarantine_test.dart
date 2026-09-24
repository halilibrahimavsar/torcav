import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:torcav/core/storage/app_database.dart';

void main() {
  late Directory dir;

  setUp(() async {
    dir = await Directory.systemTemp.createTemp('torcav_db_test');
  });

  tearDown(() {
    if (dir.existsSync()) dir.deleteSync(recursive: true);
  });

  test('heal keeps the unreadable vault instead of deleting it', () async {
    final db = '${dir.path}/torcav.sqlite';
    File(db).writeAsStringSync('vault-bytes');
    File('$db-journal').writeAsStringSync('journal');

    await AppDatabase.quarantine(db);

    expect(File(db).existsSync(), isFalse);
    expect(File('$db.quarantine').readAsStringSync(), 'vault-bytes');
    expect(File('$db.quarantine-journal').readAsStringSync(), 'journal');
  });

  test('a later heal replaces the previous quarantined copy', () async {
    final db = '${dir.path}/torcav.sqlite';
    File('$db.quarantine').writeAsStringSync('old');
    File(db).writeAsStringSync('new');

    await AppDatabase.quarantine(db);

    expect(File('$db.quarantine').readAsStringSync(), 'new');
  });
}
