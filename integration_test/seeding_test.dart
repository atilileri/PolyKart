import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:polykart/data/database.dart';
import 'package:polykart/data/models/card.dart';
import 'package:polykart/data/models/topic.dart';
import 'package:polykart/main.dart' as app;

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('Database automatically seeds on first launch', (WidgetTester tester) async {
    // Launch app, triggering initialization and seeding
    await app.main();
    await tester.pumpAndSettle();

    final isar = PolyKartDatabase.instance;
    expect(isar.isOpen, true);

    final cardsCount = await isar.cards.count();
    final topicsCount = await isar.topics.count();

    expect(cardsCount, greaterThan(0));
    expect(topicsCount, greaterThan(0));
    
    expect(cardsCount, 2); // Because our curriculum.json has 2 cards
  });
}
