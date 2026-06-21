import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:polykart/data/database.dart';
import 'package:polykart/data/models/card.dart' as pcard;
import 'package:polykart/data/models/topic.dart';
import 'package:polykart/main.dart' as app;

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('Database initializes and can store linked records', (WidgetTester tester) async {
    // Launch app
    await app.main();
    await tester.pumpAndSettle();

    final isar = PolyKartDatabase.instance;
    expect(isar.isOpen, true);

    // Create a topic
    final topic = Topic()
      ..name = 'Test Topic'
      ..description = 'Integration Test Topic';

    // Create a card
    final card = pcard.Card()
      ..sourceText = 'Araba'
      ..targetText = 'De auto'
      ..bridgeText = 'The car';

    // Store them and link
    await isar.writeTxn(() async {
      await isar.topics.put(topic);
      await isar.cards.put(card);
      card.topics.add(topic);
      await card.topics.save();
    });

    // Read back
    final retrievedCard = await isar.cards.get(card.id);
    expect(retrievedCard, isNotNull);
    expect(retrievedCard!.sourceText, 'Araba');

    // Verify linkage
    await retrievedCard.topics.load();
    expect(retrievedCard.topics.length, 1);
    expect(retrievedCard.topics.first.name, 'Test Topic');
  });
}
