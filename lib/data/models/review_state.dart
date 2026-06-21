import 'package:isar/isar.dart';

part 'review_state.g.dart';

@Embedded()
class ReviewState {
  double easeFactor = 2.5;
  int intervalDays = 0;
  DateTime nextReview = DateTime.now();
  int reviewCount = 0;
  int lapseCount = 0;
  
  // Phase mapping according to CONTEXT.md
  // New, Learning, Reviewing, Lapsed, Suspended, Buried
  @Enumerated(EnumType.name)
  CardPhase phase = CardPhase.newPhase;
}

enum CardPhase {
  newPhase,
  learning,
  reviewing,
  lapsed,
  suspended,
  buried
}
