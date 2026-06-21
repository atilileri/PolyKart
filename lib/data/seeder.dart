import 'dart:convert';
import 'package:flutter/services.dart' show rootBundle;
import 'package:isar/isar.dart';

import 'models/card.dart';
import 'models/topic.dart';

class CurriculumSeeder {
  static Future<void> seedDatabase(Isar isar) async {
    final String jsonString = await rootBundle.loadString('assets/curriculum.json');
    final Map<String, dynamic> data = jsonDecode(jsonString);

    final List<dynamic> topicsData = data['topics'] ?? [];
    final List<dynamic> cardsData = data['cards'] ?? [];

    await isar.writeTxn(() async {
      // Seed Topics
      final Map<String, Topic> topicMap = {};
      for (final t in topicsData) {
        final topic = Topic()
          ..name = t['name']
          ..description = t['description'];
        await isar.topics.put(topic);
        topicMap[topic.name] = topic;
      }

      // Seed Cards
      for (final c in cardsData) {
        final card = Card()
          ..sourceText = c['sourceText']
          ..targetText = c['targetText']
          ..bridgeText = c['bridgeText'];
        
        await isar.cards.put(card);

        final List<dynamic> cardTopics = c['topics'] ?? [];
        for (final topicName in cardTopics) {
          final topic = topicMap[topicName];
          if (topic != null) {
            card.topics.add(topic);
          }
        }
        await card.topics.save();
      }
    });
  }
}
