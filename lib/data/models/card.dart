import 'package:isar/isar.dart';
import 'topic.dart';
import 'review_state.dart';
import 'mnemonic_attachment.dart';

part 'card.g.dart';

@Collection()
class Card {
  Id id = Isar.autoIncrement;

  String sourceText = ''; // Turkish
  String targetText = ''; // Dutch
  String bridgeText = ''; // English

  String? disambiguationHint;

  // Media
  String? imagePath;
  String? customAudioPath;

  // Spaced Repetition State
  ReviewState reviewState = ReviewState();

  // Embedded lists
  List<MnemonicAttachment>? mnemonicAttachments;
  List<String>? exampleSentences;

  // Relationships
  final topics = IsarLinks<Topic>();

  // Metadata
  DateTime createdAt = DateTime.now();
  DateTime updatedAt = DateTime.now();
}
