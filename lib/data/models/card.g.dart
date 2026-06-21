// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'card.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetCardCollection on Isar {
  IsarCollection<Card> get cards => this.collection();
}

const CardSchema = CollectionSchema(
  name: r'Card',
  id: 2706062385186124215,
  properties: {
    r'bridgeText': PropertySchema(
      id: 0,
      name: r'bridgeText',
      type: IsarType.string,
    ),
    r'createdAt': PropertySchema(
      id: 1,
      name: r'createdAt',
      type: IsarType.dateTime,
    ),
    r'customAudioPath': PropertySchema(
      id: 2,
      name: r'customAudioPath',
      type: IsarType.string,
    ),
    r'disambiguationHint': PropertySchema(
      id: 3,
      name: r'disambiguationHint',
      type: IsarType.string,
    ),
    r'exampleSentences': PropertySchema(
      id: 4,
      name: r'exampleSentences',
      type: IsarType.stringList,
    ),
    r'imagePath': PropertySchema(
      id: 5,
      name: r'imagePath',
      type: IsarType.string,
    ),
    r'mnemonicAttachments': PropertySchema(
      id: 6,
      name: r'mnemonicAttachments',
      type: IsarType.objectList,
      target: r'MnemonicAttachment',
    ),
    r'reviewState': PropertySchema(
      id: 7,
      name: r'reviewState',
      type: IsarType.object,
      target: r'ReviewState',
    ),
    r'sourceText': PropertySchema(
      id: 8,
      name: r'sourceText',
      type: IsarType.string,
    ),
    r'targetText': PropertySchema(
      id: 9,
      name: r'targetText',
      type: IsarType.string,
    ),
    r'updatedAt': PropertySchema(
      id: 10,
      name: r'updatedAt',
      type: IsarType.dateTime,
    )
  },
  estimateSize: _cardEstimateSize,
  serialize: _cardSerialize,
  deserialize: _cardDeserialize,
  deserializeProp: _cardDeserializeProp,
  idName: r'id',
  indexes: {},
  links: {
    r'topics': LinkSchema(
      id: 6216192771730450386,
      name: r'topics',
      target: r'Topic',
      single: false,
    )
  },
  embeddedSchemas: {
    r'ReviewState': ReviewStateSchema,
    r'MnemonicAttachment': MnemonicAttachmentSchema
  },
  getId: _cardGetId,
  getLinks: _cardGetLinks,
  attach: _cardAttach,
  version: '3.1.0+1',
);

int _cardEstimateSize(
  Card object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.bridgeText.length * 3;
  {
    final value = object.customAudioPath;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  {
    final value = object.disambiguationHint;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  {
    final list = object.exampleSentences;
    if (list != null) {
      bytesCount += 3 + list.length * 3;
      {
        for (var i = 0; i < list.length; i++) {
          final value = list[i];
          bytesCount += value.length * 3;
        }
      }
    }
  }
  {
    final value = object.imagePath;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  {
    final list = object.mnemonicAttachments;
    if (list != null) {
      bytesCount += 3 + list.length * 3;
      {
        final offsets = allOffsets[MnemonicAttachment]!;
        for (var i = 0; i < list.length; i++) {
          final value = list[i];
          bytesCount +=
              MnemonicAttachmentSchema.estimateSize(value, offsets, allOffsets);
        }
      }
    }
  }
  bytesCount += 3 +
      ReviewStateSchema.estimateSize(
          object.reviewState, allOffsets[ReviewState]!, allOffsets);
  bytesCount += 3 + object.sourceText.length * 3;
  bytesCount += 3 + object.targetText.length * 3;
  return bytesCount;
}

void _cardSerialize(
  Card object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeString(offsets[0], object.bridgeText);
  writer.writeDateTime(offsets[1], object.createdAt);
  writer.writeString(offsets[2], object.customAudioPath);
  writer.writeString(offsets[3], object.disambiguationHint);
  writer.writeStringList(offsets[4], object.exampleSentences);
  writer.writeString(offsets[5], object.imagePath);
  writer.writeObjectList<MnemonicAttachment>(
    offsets[6],
    allOffsets,
    MnemonicAttachmentSchema.serialize,
    object.mnemonicAttachments,
  );
  writer.writeObject<ReviewState>(
    offsets[7],
    allOffsets,
    ReviewStateSchema.serialize,
    object.reviewState,
  );
  writer.writeString(offsets[8], object.sourceText);
  writer.writeString(offsets[9], object.targetText);
  writer.writeDateTime(offsets[10], object.updatedAt);
}

Card _cardDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = Card();
  object.bridgeText = reader.readString(offsets[0]);
  object.createdAt = reader.readDateTime(offsets[1]);
  object.customAudioPath = reader.readStringOrNull(offsets[2]);
  object.disambiguationHint = reader.readStringOrNull(offsets[3]);
  object.exampleSentences = reader.readStringList(offsets[4]);
  object.id = id;
  object.imagePath = reader.readStringOrNull(offsets[5]);
  object.mnemonicAttachments = reader.readObjectList<MnemonicAttachment>(
    offsets[6],
    MnemonicAttachmentSchema.deserialize,
    allOffsets,
    MnemonicAttachment(),
  );
  object.reviewState = reader.readObjectOrNull<ReviewState>(
        offsets[7],
        ReviewStateSchema.deserialize,
        allOffsets,
      ) ??
      ReviewState();
  object.sourceText = reader.readString(offsets[8]);
  object.targetText = reader.readString(offsets[9]);
  object.updatedAt = reader.readDateTime(offsets[10]);
  return object;
}

P _cardDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readString(offset)) as P;
    case 1:
      return (reader.readDateTime(offset)) as P;
    case 2:
      return (reader.readStringOrNull(offset)) as P;
    case 3:
      return (reader.readStringOrNull(offset)) as P;
    case 4:
      return (reader.readStringList(offset)) as P;
    case 5:
      return (reader.readStringOrNull(offset)) as P;
    case 6:
      return (reader.readObjectList<MnemonicAttachment>(
        offset,
        MnemonicAttachmentSchema.deserialize,
        allOffsets,
        MnemonicAttachment(),
      )) as P;
    case 7:
      return (reader.readObjectOrNull<ReviewState>(
            offset,
            ReviewStateSchema.deserialize,
            allOffsets,
          ) ??
          ReviewState()) as P;
    case 8:
      return (reader.readString(offset)) as P;
    case 9:
      return (reader.readString(offset)) as P;
    case 10:
      return (reader.readDateTime(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _cardGetId(Card object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _cardGetLinks(Card object) {
  return [object.topics];
}

void _cardAttach(IsarCollection<dynamic> col, Id id, Card object) {
  object.id = id;
  object.topics.attach(col, col.isar.collection<Topic>(), r'topics', id);
}

extension CardQueryWhereSort on QueryBuilder<Card, Card, QWhere> {
  QueryBuilder<Card, Card, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension CardQueryWhere on QueryBuilder<Card, Card, QWhereClause> {
  QueryBuilder<Card, Card, QAfterWhereClause> idEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: id,
        upper: id,
      ));
    });
  }

  QueryBuilder<Card, Card, QAfterWhereClause> idNotEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            )
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            );
      } else {
        return query
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            )
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            );
      }
    });
  }

  QueryBuilder<Card, Card, QAfterWhereClause> idGreaterThan(Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<Card, Card, QAfterWhereClause> idLessThan(Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<Card, Card, QAfterWhereClause> idBetween(
    Id lowerId,
    Id upperId, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: lowerId,
        includeLower: includeLower,
        upper: upperId,
        includeUpper: includeUpper,
      ));
    });
  }
}

extension CardQueryFilter on QueryBuilder<Card, Card, QFilterCondition> {
  QueryBuilder<Card, Card, QAfterFilterCondition> bridgeTextEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'bridgeText',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Card, Card, QAfterFilterCondition> bridgeTextGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'bridgeText',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Card, Card, QAfterFilterCondition> bridgeTextLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'bridgeText',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Card, Card, QAfterFilterCondition> bridgeTextBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'bridgeText',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Card, Card, QAfterFilterCondition> bridgeTextStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'bridgeText',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Card, Card, QAfterFilterCondition> bridgeTextEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'bridgeText',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Card, Card, QAfterFilterCondition> bridgeTextContains(
      String value,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'bridgeText',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Card, Card, QAfterFilterCondition> bridgeTextMatches(
      String pattern,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'bridgeText',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Card, Card, QAfterFilterCondition> bridgeTextIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'bridgeText',
        value: '',
      ));
    });
  }

  QueryBuilder<Card, Card, QAfterFilterCondition> bridgeTextIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'bridgeText',
        value: '',
      ));
    });
  }

  QueryBuilder<Card, Card, QAfterFilterCondition> createdAtEqualTo(
      DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'createdAt',
        value: value,
      ));
    });
  }

  QueryBuilder<Card, Card, QAfterFilterCondition> createdAtGreaterThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'createdAt',
        value: value,
      ));
    });
  }

  QueryBuilder<Card, Card, QAfterFilterCondition> createdAtLessThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'createdAt',
        value: value,
      ));
    });
  }

  QueryBuilder<Card, Card, QAfterFilterCondition> createdAtBetween(
    DateTime lower,
    DateTime upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'createdAt',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<Card, Card, QAfterFilterCondition> customAudioPathIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'customAudioPath',
      ));
    });
  }

  QueryBuilder<Card, Card, QAfterFilterCondition> customAudioPathIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'customAudioPath',
      ));
    });
  }

  QueryBuilder<Card, Card, QAfterFilterCondition> customAudioPathEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'customAudioPath',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Card, Card, QAfterFilterCondition> customAudioPathGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'customAudioPath',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Card, Card, QAfterFilterCondition> customAudioPathLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'customAudioPath',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Card, Card, QAfterFilterCondition> customAudioPathBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'customAudioPath',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Card, Card, QAfterFilterCondition> customAudioPathStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'customAudioPath',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Card, Card, QAfterFilterCondition> customAudioPathEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'customAudioPath',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Card, Card, QAfterFilterCondition> customAudioPathContains(
      String value,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'customAudioPath',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Card, Card, QAfterFilterCondition> customAudioPathMatches(
      String pattern,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'customAudioPath',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Card, Card, QAfterFilterCondition> customAudioPathIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'customAudioPath',
        value: '',
      ));
    });
  }

  QueryBuilder<Card, Card, QAfterFilterCondition> customAudioPathIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'customAudioPath',
        value: '',
      ));
    });
  }

  QueryBuilder<Card, Card, QAfterFilterCondition> disambiguationHintIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'disambiguationHint',
      ));
    });
  }

  QueryBuilder<Card, Card, QAfterFilterCondition>
      disambiguationHintIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'disambiguationHint',
      ));
    });
  }

  QueryBuilder<Card, Card, QAfterFilterCondition> disambiguationHintEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'disambiguationHint',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Card, Card, QAfterFilterCondition> disambiguationHintGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'disambiguationHint',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Card, Card, QAfterFilterCondition> disambiguationHintLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'disambiguationHint',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Card, Card, QAfterFilterCondition> disambiguationHintBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'disambiguationHint',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Card, Card, QAfterFilterCondition> disambiguationHintStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'disambiguationHint',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Card, Card, QAfterFilterCondition> disambiguationHintEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'disambiguationHint',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Card, Card, QAfterFilterCondition> disambiguationHintContains(
      String value,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'disambiguationHint',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Card, Card, QAfterFilterCondition> disambiguationHintMatches(
      String pattern,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'disambiguationHint',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Card, Card, QAfterFilterCondition> disambiguationHintIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'disambiguationHint',
        value: '',
      ));
    });
  }

  QueryBuilder<Card, Card, QAfterFilterCondition>
      disambiguationHintIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'disambiguationHint',
        value: '',
      ));
    });
  }

  QueryBuilder<Card, Card, QAfterFilterCondition> exampleSentencesIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'exampleSentences',
      ));
    });
  }

  QueryBuilder<Card, Card, QAfterFilterCondition> exampleSentencesIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'exampleSentences',
      ));
    });
  }

  QueryBuilder<Card, Card, QAfterFilterCondition>
      exampleSentencesElementEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'exampleSentences',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Card, Card, QAfterFilterCondition>
      exampleSentencesElementGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'exampleSentences',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Card, Card, QAfterFilterCondition>
      exampleSentencesElementLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'exampleSentences',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Card, Card, QAfterFilterCondition>
      exampleSentencesElementBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'exampleSentences',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Card, Card, QAfterFilterCondition>
      exampleSentencesElementStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'exampleSentences',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Card, Card, QAfterFilterCondition>
      exampleSentencesElementEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'exampleSentences',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Card, Card, QAfterFilterCondition>
      exampleSentencesElementContains(String value,
          {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'exampleSentences',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Card, Card, QAfterFilterCondition>
      exampleSentencesElementMatches(String pattern,
          {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'exampleSentences',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Card, Card, QAfterFilterCondition>
      exampleSentencesElementIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'exampleSentences',
        value: '',
      ));
    });
  }

  QueryBuilder<Card, Card, QAfterFilterCondition>
      exampleSentencesElementIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'exampleSentences',
        value: '',
      ));
    });
  }

  QueryBuilder<Card, Card, QAfterFilterCondition> exampleSentencesLengthEqualTo(
      int length) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'exampleSentences',
        length,
        true,
        length,
        true,
      );
    });
  }

  QueryBuilder<Card, Card, QAfterFilterCondition> exampleSentencesIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'exampleSentences',
        0,
        true,
        0,
        true,
      );
    });
  }

  QueryBuilder<Card, Card, QAfterFilterCondition> exampleSentencesIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'exampleSentences',
        0,
        false,
        999999,
        true,
      );
    });
  }

  QueryBuilder<Card, Card, QAfterFilterCondition>
      exampleSentencesLengthLessThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'exampleSentences',
        0,
        true,
        length,
        include,
      );
    });
  }

  QueryBuilder<Card, Card, QAfterFilterCondition>
      exampleSentencesLengthGreaterThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'exampleSentences',
        length,
        include,
        999999,
        true,
      );
    });
  }

  QueryBuilder<Card, Card, QAfterFilterCondition> exampleSentencesLengthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'exampleSentences',
        lower,
        includeLower,
        upper,
        includeUpper,
      );
    });
  }

  QueryBuilder<Card, Card, QAfterFilterCondition> idEqualTo(Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<Card, Card, QAfterFilterCondition> idGreaterThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<Card, Card, QAfterFilterCondition> idLessThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<Card, Card, QAfterFilterCondition> idBetween(
    Id lower,
    Id upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'id',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<Card, Card, QAfterFilterCondition> imagePathIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'imagePath',
      ));
    });
  }

  QueryBuilder<Card, Card, QAfterFilterCondition> imagePathIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'imagePath',
      ));
    });
  }

  QueryBuilder<Card, Card, QAfterFilterCondition> imagePathEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'imagePath',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Card, Card, QAfterFilterCondition> imagePathGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'imagePath',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Card, Card, QAfterFilterCondition> imagePathLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'imagePath',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Card, Card, QAfterFilterCondition> imagePathBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'imagePath',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Card, Card, QAfterFilterCondition> imagePathStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'imagePath',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Card, Card, QAfterFilterCondition> imagePathEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'imagePath',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Card, Card, QAfterFilterCondition> imagePathContains(
      String value,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'imagePath',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Card, Card, QAfterFilterCondition> imagePathMatches(
      String pattern,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'imagePath',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Card, Card, QAfterFilterCondition> imagePathIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'imagePath',
        value: '',
      ));
    });
  }

  QueryBuilder<Card, Card, QAfterFilterCondition> imagePathIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'imagePath',
        value: '',
      ));
    });
  }

  QueryBuilder<Card, Card, QAfterFilterCondition> mnemonicAttachmentsIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'mnemonicAttachments',
      ));
    });
  }

  QueryBuilder<Card, Card, QAfterFilterCondition>
      mnemonicAttachmentsIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'mnemonicAttachments',
      ));
    });
  }

  QueryBuilder<Card, Card, QAfterFilterCondition>
      mnemonicAttachmentsLengthEqualTo(int length) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'mnemonicAttachments',
        length,
        true,
        length,
        true,
      );
    });
  }

  QueryBuilder<Card, Card, QAfterFilterCondition> mnemonicAttachmentsIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'mnemonicAttachments',
        0,
        true,
        0,
        true,
      );
    });
  }

  QueryBuilder<Card, Card, QAfterFilterCondition>
      mnemonicAttachmentsIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'mnemonicAttachments',
        0,
        false,
        999999,
        true,
      );
    });
  }

  QueryBuilder<Card, Card, QAfterFilterCondition>
      mnemonicAttachmentsLengthLessThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'mnemonicAttachments',
        0,
        true,
        length,
        include,
      );
    });
  }

  QueryBuilder<Card, Card, QAfterFilterCondition>
      mnemonicAttachmentsLengthGreaterThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'mnemonicAttachments',
        length,
        include,
        999999,
        true,
      );
    });
  }

  QueryBuilder<Card, Card, QAfterFilterCondition>
      mnemonicAttachmentsLengthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'mnemonicAttachments',
        lower,
        includeLower,
        upper,
        includeUpper,
      );
    });
  }

  QueryBuilder<Card, Card, QAfterFilterCondition> sourceTextEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'sourceText',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Card, Card, QAfterFilterCondition> sourceTextGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'sourceText',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Card, Card, QAfterFilterCondition> sourceTextLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'sourceText',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Card, Card, QAfterFilterCondition> sourceTextBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'sourceText',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Card, Card, QAfterFilterCondition> sourceTextStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'sourceText',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Card, Card, QAfterFilterCondition> sourceTextEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'sourceText',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Card, Card, QAfterFilterCondition> sourceTextContains(
      String value,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'sourceText',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Card, Card, QAfterFilterCondition> sourceTextMatches(
      String pattern,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'sourceText',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Card, Card, QAfterFilterCondition> sourceTextIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'sourceText',
        value: '',
      ));
    });
  }

  QueryBuilder<Card, Card, QAfterFilterCondition> sourceTextIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'sourceText',
        value: '',
      ));
    });
  }

  QueryBuilder<Card, Card, QAfterFilterCondition> targetTextEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'targetText',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Card, Card, QAfterFilterCondition> targetTextGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'targetText',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Card, Card, QAfterFilterCondition> targetTextLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'targetText',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Card, Card, QAfterFilterCondition> targetTextBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'targetText',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Card, Card, QAfterFilterCondition> targetTextStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'targetText',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Card, Card, QAfterFilterCondition> targetTextEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'targetText',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Card, Card, QAfterFilterCondition> targetTextContains(
      String value,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'targetText',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Card, Card, QAfterFilterCondition> targetTextMatches(
      String pattern,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'targetText',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Card, Card, QAfterFilterCondition> targetTextIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'targetText',
        value: '',
      ));
    });
  }

  QueryBuilder<Card, Card, QAfterFilterCondition> targetTextIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'targetText',
        value: '',
      ));
    });
  }

  QueryBuilder<Card, Card, QAfterFilterCondition> updatedAtEqualTo(
      DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'updatedAt',
        value: value,
      ));
    });
  }

  QueryBuilder<Card, Card, QAfterFilterCondition> updatedAtGreaterThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'updatedAt',
        value: value,
      ));
    });
  }

  QueryBuilder<Card, Card, QAfterFilterCondition> updatedAtLessThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'updatedAt',
        value: value,
      ));
    });
  }

  QueryBuilder<Card, Card, QAfterFilterCondition> updatedAtBetween(
    DateTime lower,
    DateTime upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'updatedAt',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }
}

extension CardQueryObject on QueryBuilder<Card, Card, QFilterCondition> {
  QueryBuilder<Card, Card, QAfterFilterCondition> mnemonicAttachmentsElement(
      FilterQuery<MnemonicAttachment> q) {
    return QueryBuilder.apply(this, (query) {
      return query.object(q, r'mnemonicAttachments');
    });
  }

  QueryBuilder<Card, Card, QAfterFilterCondition> reviewState(
      FilterQuery<ReviewState> q) {
    return QueryBuilder.apply(this, (query) {
      return query.object(q, r'reviewState');
    });
  }
}

extension CardQueryLinks on QueryBuilder<Card, Card, QFilterCondition> {
  QueryBuilder<Card, Card, QAfterFilterCondition> topics(FilterQuery<Topic> q) {
    return QueryBuilder.apply(this, (query) {
      return query.link(q, r'topics');
    });
  }

  QueryBuilder<Card, Card, QAfterFilterCondition> topicsLengthEqualTo(
      int length) {
    return QueryBuilder.apply(this, (query) {
      return query.linkLength(r'topics', length, true, length, true);
    });
  }

  QueryBuilder<Card, Card, QAfterFilterCondition> topicsIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.linkLength(r'topics', 0, true, 0, true);
    });
  }

  QueryBuilder<Card, Card, QAfterFilterCondition> topicsIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.linkLength(r'topics', 0, false, 999999, true);
    });
  }

  QueryBuilder<Card, Card, QAfterFilterCondition> topicsLengthLessThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.linkLength(r'topics', 0, true, length, include);
    });
  }

  QueryBuilder<Card, Card, QAfterFilterCondition> topicsLengthGreaterThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.linkLength(r'topics', length, include, 999999, true);
    });
  }

  QueryBuilder<Card, Card, QAfterFilterCondition> topicsLengthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.linkLength(
          r'topics', lower, includeLower, upper, includeUpper);
    });
  }
}

extension CardQuerySortBy on QueryBuilder<Card, Card, QSortBy> {
  QueryBuilder<Card, Card, QAfterSortBy> sortByBridgeText() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'bridgeText', Sort.asc);
    });
  }

  QueryBuilder<Card, Card, QAfterSortBy> sortByBridgeTextDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'bridgeText', Sort.desc);
    });
  }

  QueryBuilder<Card, Card, QAfterSortBy> sortByCreatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.asc);
    });
  }

  QueryBuilder<Card, Card, QAfterSortBy> sortByCreatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.desc);
    });
  }

  QueryBuilder<Card, Card, QAfterSortBy> sortByCustomAudioPath() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'customAudioPath', Sort.asc);
    });
  }

  QueryBuilder<Card, Card, QAfterSortBy> sortByCustomAudioPathDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'customAudioPath', Sort.desc);
    });
  }

  QueryBuilder<Card, Card, QAfterSortBy> sortByDisambiguationHint() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'disambiguationHint', Sort.asc);
    });
  }

  QueryBuilder<Card, Card, QAfterSortBy> sortByDisambiguationHintDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'disambiguationHint', Sort.desc);
    });
  }

  QueryBuilder<Card, Card, QAfterSortBy> sortByImagePath() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'imagePath', Sort.asc);
    });
  }

  QueryBuilder<Card, Card, QAfterSortBy> sortByImagePathDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'imagePath', Sort.desc);
    });
  }

  QueryBuilder<Card, Card, QAfterSortBy> sortBySourceText() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'sourceText', Sort.asc);
    });
  }

  QueryBuilder<Card, Card, QAfterSortBy> sortBySourceTextDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'sourceText', Sort.desc);
    });
  }

  QueryBuilder<Card, Card, QAfterSortBy> sortByTargetText() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'targetText', Sort.asc);
    });
  }

  QueryBuilder<Card, Card, QAfterSortBy> sortByTargetTextDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'targetText', Sort.desc);
    });
  }

  QueryBuilder<Card, Card, QAfterSortBy> sortByUpdatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.asc);
    });
  }

  QueryBuilder<Card, Card, QAfterSortBy> sortByUpdatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.desc);
    });
  }
}

extension CardQuerySortThenBy on QueryBuilder<Card, Card, QSortThenBy> {
  QueryBuilder<Card, Card, QAfterSortBy> thenByBridgeText() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'bridgeText', Sort.asc);
    });
  }

  QueryBuilder<Card, Card, QAfterSortBy> thenByBridgeTextDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'bridgeText', Sort.desc);
    });
  }

  QueryBuilder<Card, Card, QAfterSortBy> thenByCreatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.asc);
    });
  }

  QueryBuilder<Card, Card, QAfterSortBy> thenByCreatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.desc);
    });
  }

  QueryBuilder<Card, Card, QAfterSortBy> thenByCustomAudioPath() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'customAudioPath', Sort.asc);
    });
  }

  QueryBuilder<Card, Card, QAfterSortBy> thenByCustomAudioPathDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'customAudioPath', Sort.desc);
    });
  }

  QueryBuilder<Card, Card, QAfterSortBy> thenByDisambiguationHint() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'disambiguationHint', Sort.asc);
    });
  }

  QueryBuilder<Card, Card, QAfterSortBy> thenByDisambiguationHintDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'disambiguationHint', Sort.desc);
    });
  }

  QueryBuilder<Card, Card, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<Card, Card, QAfterSortBy> thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<Card, Card, QAfterSortBy> thenByImagePath() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'imagePath', Sort.asc);
    });
  }

  QueryBuilder<Card, Card, QAfterSortBy> thenByImagePathDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'imagePath', Sort.desc);
    });
  }

  QueryBuilder<Card, Card, QAfterSortBy> thenBySourceText() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'sourceText', Sort.asc);
    });
  }

  QueryBuilder<Card, Card, QAfterSortBy> thenBySourceTextDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'sourceText', Sort.desc);
    });
  }

  QueryBuilder<Card, Card, QAfterSortBy> thenByTargetText() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'targetText', Sort.asc);
    });
  }

  QueryBuilder<Card, Card, QAfterSortBy> thenByTargetTextDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'targetText', Sort.desc);
    });
  }

  QueryBuilder<Card, Card, QAfterSortBy> thenByUpdatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.asc);
    });
  }

  QueryBuilder<Card, Card, QAfterSortBy> thenByUpdatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.desc);
    });
  }
}

extension CardQueryWhereDistinct on QueryBuilder<Card, Card, QDistinct> {
  QueryBuilder<Card, Card, QDistinct> distinctByBridgeText(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'bridgeText', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<Card, Card, QDistinct> distinctByCreatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'createdAt');
    });
  }

  QueryBuilder<Card, Card, QDistinct> distinctByCustomAudioPath(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'customAudioPath',
          caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<Card, Card, QDistinct> distinctByDisambiguationHint(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'disambiguationHint',
          caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<Card, Card, QDistinct> distinctByExampleSentences() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'exampleSentences');
    });
  }

  QueryBuilder<Card, Card, QDistinct> distinctByImagePath(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'imagePath', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<Card, Card, QDistinct> distinctBySourceText(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'sourceText', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<Card, Card, QDistinct> distinctByTargetText(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'targetText', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<Card, Card, QDistinct> distinctByUpdatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'updatedAt');
    });
  }
}

extension CardQueryProperty on QueryBuilder<Card, Card, QQueryProperty> {
  QueryBuilder<Card, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<Card, String, QQueryOperations> bridgeTextProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'bridgeText');
    });
  }

  QueryBuilder<Card, DateTime, QQueryOperations> createdAtProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'createdAt');
    });
  }

  QueryBuilder<Card, String?, QQueryOperations> customAudioPathProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'customAudioPath');
    });
  }

  QueryBuilder<Card, String?, QQueryOperations> disambiguationHintProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'disambiguationHint');
    });
  }

  QueryBuilder<Card, List<String>?, QQueryOperations>
      exampleSentencesProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'exampleSentences');
    });
  }

  QueryBuilder<Card, String?, QQueryOperations> imagePathProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'imagePath');
    });
  }

  QueryBuilder<Card, List<MnemonicAttachment>?, QQueryOperations>
      mnemonicAttachmentsProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'mnemonicAttachments');
    });
  }

  QueryBuilder<Card, ReviewState, QQueryOperations> reviewStateProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'reviewState');
    });
  }

  QueryBuilder<Card, String, QQueryOperations> sourceTextProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'sourceText');
    });
  }

  QueryBuilder<Card, String, QQueryOperations> targetTextProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'targetText');
    });
  }

  QueryBuilder<Card, DateTime, QQueryOperations> updatedAtProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'updatedAt');
    });
  }
}
