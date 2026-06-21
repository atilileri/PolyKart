import 'package:isar/isar.dart';
import 'package:path_provider/path_provider.dart';

import 'models/card.dart';
import 'models/topic.dart';
import 'seeder.dart';

class PolyKartDatabase {
  static late Isar _isar;

  static Isar get instance => _isar;

  static Future<void> init() async {
    final dir = await getApplicationDocumentsDirectory();
    _isar = await Isar.open(
      [CardSchema, TopicSchema],
      directory: dir.path,
    );

    if (await _isar.cards.count() == 0) {
      await CurriculumSeeder.seedDatabase(_isar);
    }
  }
}
