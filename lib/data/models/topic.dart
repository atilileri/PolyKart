import 'package:isar/isar.dart';
import 'card.dart';

part 'topic.g.dart';

@Collection()
class Topic {
  Id id = Isar.autoIncrement;

  @Index(unique: true)
  late String name;

  String? description;

  @Backlink(to: 'topics')
  final cards = IsarLinks<Card>();
}
