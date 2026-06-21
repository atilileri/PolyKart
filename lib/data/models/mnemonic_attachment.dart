import 'package:isar/isar.dart';

part 'mnemonic_attachment.g.dart';

@Embedded()
class MnemonicAttachment {
  @Enumerated(EnumType.name)
  MnemonicType type = MnemonicType.keywordMethod;

  // For Keyword Method
  String? keyword;
  String? bridgingImage; // Path to local file

  // For Association Chain
  List<String>? chainSteps;

  // For Contrast Link
  String? antonym;

  // For Loci Tag
  String? spatialLabel;
  
  // General note/description
  String? note;
}

enum MnemonicType {
  keywordMethod,
  associationChain,
  contrastLink,
  lociTag
}
