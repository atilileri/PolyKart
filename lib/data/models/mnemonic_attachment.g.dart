// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mnemonic_attachment.dart';

// **************************************************************************
// IsarEmbeddedGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

const MnemonicAttachmentSchema = Schema(
  name: r'MnemonicAttachment',
  id: 6354937806040993585,
  properties: {
    r'antonym': PropertySchema(
      id: 0,
      name: r'antonym',
      type: IsarType.string,
    ),
    r'bridgingImage': PropertySchema(
      id: 1,
      name: r'bridgingImage',
      type: IsarType.string,
    ),
    r'chainSteps': PropertySchema(
      id: 2,
      name: r'chainSteps',
      type: IsarType.stringList,
    ),
    r'keyword': PropertySchema(
      id: 3,
      name: r'keyword',
      type: IsarType.string,
    ),
    r'note': PropertySchema(
      id: 4,
      name: r'note',
      type: IsarType.string,
    ),
    r'spatialLabel': PropertySchema(
      id: 5,
      name: r'spatialLabel',
      type: IsarType.string,
    ),
    r'type': PropertySchema(
      id: 6,
      name: r'type',
      type: IsarType.string,
      enumMap: _MnemonicAttachmenttypeEnumValueMap,
    )
  },
  estimateSize: _mnemonicAttachmentEstimateSize,
  serialize: _mnemonicAttachmentSerialize,
  deserialize: _mnemonicAttachmentDeserialize,
  deserializeProp: _mnemonicAttachmentDeserializeProp,
);

int _mnemonicAttachmentEstimateSize(
  MnemonicAttachment object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  {
    final value = object.antonym;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  {
    final value = object.bridgingImage;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  {
    final list = object.chainSteps;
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
    final value = object.keyword;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  {
    final value = object.note;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  {
    final value = object.spatialLabel;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  bytesCount += 3 + object.type.name.length * 3;
  return bytesCount;
}

void _mnemonicAttachmentSerialize(
  MnemonicAttachment object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeString(offsets[0], object.antonym);
  writer.writeString(offsets[1], object.bridgingImage);
  writer.writeStringList(offsets[2], object.chainSteps);
  writer.writeString(offsets[3], object.keyword);
  writer.writeString(offsets[4], object.note);
  writer.writeString(offsets[5], object.spatialLabel);
  writer.writeString(offsets[6], object.type.name);
}

MnemonicAttachment _mnemonicAttachmentDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = MnemonicAttachment();
  object.antonym = reader.readStringOrNull(offsets[0]);
  object.bridgingImage = reader.readStringOrNull(offsets[1]);
  object.chainSteps = reader.readStringList(offsets[2]);
  object.keyword = reader.readStringOrNull(offsets[3]);
  object.note = reader.readStringOrNull(offsets[4]);
  object.spatialLabel = reader.readStringOrNull(offsets[5]);
  object.type = _MnemonicAttachmenttypeValueEnumMap[
          reader.readStringOrNull(offsets[6])] ??
      MnemonicType.keywordMethod;
  return object;
}

P _mnemonicAttachmentDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readStringOrNull(offset)) as P;
    case 1:
      return (reader.readStringOrNull(offset)) as P;
    case 2:
      return (reader.readStringList(offset)) as P;
    case 3:
      return (reader.readStringOrNull(offset)) as P;
    case 4:
      return (reader.readStringOrNull(offset)) as P;
    case 5:
      return (reader.readStringOrNull(offset)) as P;
    case 6:
      return (_MnemonicAttachmenttypeValueEnumMap[
              reader.readStringOrNull(offset)] ??
          MnemonicType.keywordMethod) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

const _MnemonicAttachmenttypeEnumValueMap = {
  r'keywordMethod': r'keywordMethod',
  r'associationChain': r'associationChain',
  r'contrastLink': r'contrastLink',
  r'lociTag': r'lociTag',
};
const _MnemonicAttachmenttypeValueEnumMap = {
  r'keywordMethod': MnemonicType.keywordMethod,
  r'associationChain': MnemonicType.associationChain,
  r'contrastLink': MnemonicType.contrastLink,
  r'lociTag': MnemonicType.lociTag,
};

extension MnemonicAttachmentQueryFilter
    on QueryBuilder<MnemonicAttachment, MnemonicAttachment, QFilterCondition> {
  QueryBuilder<MnemonicAttachment, MnemonicAttachment, QAfterFilterCondition>
      antonymIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'antonym',
      ));
    });
  }

  QueryBuilder<MnemonicAttachment, MnemonicAttachment, QAfterFilterCondition>
      antonymIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'antonym',
      ));
    });
  }

  QueryBuilder<MnemonicAttachment, MnemonicAttachment, QAfterFilterCondition>
      antonymEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'antonym',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MnemonicAttachment, MnemonicAttachment, QAfterFilterCondition>
      antonymGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'antonym',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MnemonicAttachment, MnemonicAttachment, QAfterFilterCondition>
      antonymLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'antonym',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MnemonicAttachment, MnemonicAttachment, QAfterFilterCondition>
      antonymBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'antonym',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MnemonicAttachment, MnemonicAttachment, QAfterFilterCondition>
      antonymStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'antonym',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MnemonicAttachment, MnemonicAttachment, QAfterFilterCondition>
      antonymEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'antonym',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MnemonicAttachment, MnemonicAttachment, QAfterFilterCondition>
      antonymContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'antonym',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MnemonicAttachment, MnemonicAttachment, QAfterFilterCondition>
      antonymMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'antonym',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MnemonicAttachment, MnemonicAttachment, QAfterFilterCondition>
      antonymIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'antonym',
        value: '',
      ));
    });
  }

  QueryBuilder<MnemonicAttachment, MnemonicAttachment, QAfterFilterCondition>
      antonymIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'antonym',
        value: '',
      ));
    });
  }

  QueryBuilder<MnemonicAttachment, MnemonicAttachment, QAfterFilterCondition>
      bridgingImageIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'bridgingImage',
      ));
    });
  }

  QueryBuilder<MnemonicAttachment, MnemonicAttachment, QAfterFilterCondition>
      bridgingImageIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'bridgingImage',
      ));
    });
  }

  QueryBuilder<MnemonicAttachment, MnemonicAttachment, QAfterFilterCondition>
      bridgingImageEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'bridgingImage',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MnemonicAttachment, MnemonicAttachment, QAfterFilterCondition>
      bridgingImageGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'bridgingImage',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MnemonicAttachment, MnemonicAttachment, QAfterFilterCondition>
      bridgingImageLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'bridgingImage',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MnemonicAttachment, MnemonicAttachment, QAfterFilterCondition>
      bridgingImageBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'bridgingImage',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MnemonicAttachment, MnemonicAttachment, QAfterFilterCondition>
      bridgingImageStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'bridgingImage',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MnemonicAttachment, MnemonicAttachment, QAfterFilterCondition>
      bridgingImageEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'bridgingImage',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MnemonicAttachment, MnemonicAttachment, QAfterFilterCondition>
      bridgingImageContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'bridgingImage',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MnemonicAttachment, MnemonicAttachment, QAfterFilterCondition>
      bridgingImageMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'bridgingImage',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MnemonicAttachment, MnemonicAttachment, QAfterFilterCondition>
      bridgingImageIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'bridgingImage',
        value: '',
      ));
    });
  }

  QueryBuilder<MnemonicAttachment, MnemonicAttachment, QAfterFilterCondition>
      bridgingImageIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'bridgingImage',
        value: '',
      ));
    });
  }

  QueryBuilder<MnemonicAttachment, MnemonicAttachment, QAfterFilterCondition>
      chainStepsIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'chainSteps',
      ));
    });
  }

  QueryBuilder<MnemonicAttachment, MnemonicAttachment, QAfterFilterCondition>
      chainStepsIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'chainSteps',
      ));
    });
  }

  QueryBuilder<MnemonicAttachment, MnemonicAttachment, QAfterFilterCondition>
      chainStepsElementEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'chainSteps',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MnemonicAttachment, MnemonicAttachment, QAfterFilterCondition>
      chainStepsElementGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'chainSteps',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MnemonicAttachment, MnemonicAttachment, QAfterFilterCondition>
      chainStepsElementLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'chainSteps',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MnemonicAttachment, MnemonicAttachment, QAfterFilterCondition>
      chainStepsElementBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'chainSteps',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MnemonicAttachment, MnemonicAttachment, QAfterFilterCondition>
      chainStepsElementStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'chainSteps',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MnemonicAttachment, MnemonicAttachment, QAfterFilterCondition>
      chainStepsElementEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'chainSteps',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MnemonicAttachment, MnemonicAttachment, QAfterFilterCondition>
      chainStepsElementContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'chainSteps',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MnemonicAttachment, MnemonicAttachment, QAfterFilterCondition>
      chainStepsElementMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'chainSteps',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MnemonicAttachment, MnemonicAttachment, QAfterFilterCondition>
      chainStepsElementIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'chainSteps',
        value: '',
      ));
    });
  }

  QueryBuilder<MnemonicAttachment, MnemonicAttachment, QAfterFilterCondition>
      chainStepsElementIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'chainSteps',
        value: '',
      ));
    });
  }

  QueryBuilder<MnemonicAttachment, MnemonicAttachment, QAfterFilterCondition>
      chainStepsLengthEqualTo(int length) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'chainSteps',
        length,
        true,
        length,
        true,
      );
    });
  }

  QueryBuilder<MnemonicAttachment, MnemonicAttachment, QAfterFilterCondition>
      chainStepsIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'chainSteps',
        0,
        true,
        0,
        true,
      );
    });
  }

  QueryBuilder<MnemonicAttachment, MnemonicAttachment, QAfterFilterCondition>
      chainStepsIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'chainSteps',
        0,
        false,
        999999,
        true,
      );
    });
  }

  QueryBuilder<MnemonicAttachment, MnemonicAttachment, QAfterFilterCondition>
      chainStepsLengthLessThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'chainSteps',
        0,
        true,
        length,
        include,
      );
    });
  }

  QueryBuilder<MnemonicAttachment, MnemonicAttachment, QAfterFilterCondition>
      chainStepsLengthGreaterThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'chainSteps',
        length,
        include,
        999999,
        true,
      );
    });
  }

  QueryBuilder<MnemonicAttachment, MnemonicAttachment, QAfterFilterCondition>
      chainStepsLengthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'chainSteps',
        lower,
        includeLower,
        upper,
        includeUpper,
      );
    });
  }

  QueryBuilder<MnemonicAttachment, MnemonicAttachment, QAfterFilterCondition>
      keywordIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'keyword',
      ));
    });
  }

  QueryBuilder<MnemonicAttachment, MnemonicAttachment, QAfterFilterCondition>
      keywordIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'keyword',
      ));
    });
  }

  QueryBuilder<MnemonicAttachment, MnemonicAttachment, QAfterFilterCondition>
      keywordEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'keyword',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MnemonicAttachment, MnemonicAttachment, QAfterFilterCondition>
      keywordGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'keyword',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MnemonicAttachment, MnemonicAttachment, QAfterFilterCondition>
      keywordLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'keyword',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MnemonicAttachment, MnemonicAttachment, QAfterFilterCondition>
      keywordBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'keyword',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MnemonicAttachment, MnemonicAttachment, QAfterFilterCondition>
      keywordStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'keyword',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MnemonicAttachment, MnemonicAttachment, QAfterFilterCondition>
      keywordEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'keyword',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MnemonicAttachment, MnemonicAttachment, QAfterFilterCondition>
      keywordContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'keyword',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MnemonicAttachment, MnemonicAttachment, QAfterFilterCondition>
      keywordMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'keyword',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MnemonicAttachment, MnemonicAttachment, QAfterFilterCondition>
      keywordIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'keyword',
        value: '',
      ));
    });
  }

  QueryBuilder<MnemonicAttachment, MnemonicAttachment, QAfterFilterCondition>
      keywordIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'keyword',
        value: '',
      ));
    });
  }

  QueryBuilder<MnemonicAttachment, MnemonicAttachment, QAfterFilterCondition>
      noteIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'note',
      ));
    });
  }

  QueryBuilder<MnemonicAttachment, MnemonicAttachment, QAfterFilterCondition>
      noteIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'note',
      ));
    });
  }

  QueryBuilder<MnemonicAttachment, MnemonicAttachment, QAfterFilterCondition>
      noteEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'note',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MnemonicAttachment, MnemonicAttachment, QAfterFilterCondition>
      noteGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'note',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MnemonicAttachment, MnemonicAttachment, QAfterFilterCondition>
      noteLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'note',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MnemonicAttachment, MnemonicAttachment, QAfterFilterCondition>
      noteBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'note',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MnemonicAttachment, MnemonicAttachment, QAfterFilterCondition>
      noteStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'note',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MnemonicAttachment, MnemonicAttachment, QAfterFilterCondition>
      noteEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'note',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MnemonicAttachment, MnemonicAttachment, QAfterFilterCondition>
      noteContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'note',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MnemonicAttachment, MnemonicAttachment, QAfterFilterCondition>
      noteMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'note',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MnemonicAttachment, MnemonicAttachment, QAfterFilterCondition>
      noteIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'note',
        value: '',
      ));
    });
  }

  QueryBuilder<MnemonicAttachment, MnemonicAttachment, QAfterFilterCondition>
      noteIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'note',
        value: '',
      ));
    });
  }

  QueryBuilder<MnemonicAttachment, MnemonicAttachment, QAfterFilterCondition>
      spatialLabelIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'spatialLabel',
      ));
    });
  }

  QueryBuilder<MnemonicAttachment, MnemonicAttachment, QAfterFilterCondition>
      spatialLabelIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'spatialLabel',
      ));
    });
  }

  QueryBuilder<MnemonicAttachment, MnemonicAttachment, QAfterFilterCondition>
      spatialLabelEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'spatialLabel',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MnemonicAttachment, MnemonicAttachment, QAfterFilterCondition>
      spatialLabelGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'spatialLabel',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MnemonicAttachment, MnemonicAttachment, QAfterFilterCondition>
      spatialLabelLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'spatialLabel',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MnemonicAttachment, MnemonicAttachment, QAfterFilterCondition>
      spatialLabelBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'spatialLabel',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MnemonicAttachment, MnemonicAttachment, QAfterFilterCondition>
      spatialLabelStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'spatialLabel',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MnemonicAttachment, MnemonicAttachment, QAfterFilterCondition>
      spatialLabelEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'spatialLabel',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MnemonicAttachment, MnemonicAttachment, QAfterFilterCondition>
      spatialLabelContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'spatialLabel',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MnemonicAttachment, MnemonicAttachment, QAfterFilterCondition>
      spatialLabelMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'spatialLabel',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MnemonicAttachment, MnemonicAttachment, QAfterFilterCondition>
      spatialLabelIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'spatialLabel',
        value: '',
      ));
    });
  }

  QueryBuilder<MnemonicAttachment, MnemonicAttachment, QAfterFilterCondition>
      spatialLabelIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'spatialLabel',
        value: '',
      ));
    });
  }

  QueryBuilder<MnemonicAttachment, MnemonicAttachment, QAfterFilterCondition>
      typeEqualTo(
    MnemonicType value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'type',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MnemonicAttachment, MnemonicAttachment, QAfterFilterCondition>
      typeGreaterThan(
    MnemonicType value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'type',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MnemonicAttachment, MnemonicAttachment, QAfterFilterCondition>
      typeLessThan(
    MnemonicType value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'type',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MnemonicAttachment, MnemonicAttachment, QAfterFilterCondition>
      typeBetween(
    MnemonicType lower,
    MnemonicType upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'type',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MnemonicAttachment, MnemonicAttachment, QAfterFilterCondition>
      typeStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'type',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MnemonicAttachment, MnemonicAttachment, QAfterFilterCondition>
      typeEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'type',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MnemonicAttachment, MnemonicAttachment, QAfterFilterCondition>
      typeContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'type',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MnemonicAttachment, MnemonicAttachment, QAfterFilterCondition>
      typeMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'type',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MnemonicAttachment, MnemonicAttachment, QAfterFilterCondition>
      typeIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'type',
        value: '',
      ));
    });
  }

  QueryBuilder<MnemonicAttachment, MnemonicAttachment, QAfterFilterCondition>
      typeIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'type',
        value: '',
      ));
    });
  }
}

extension MnemonicAttachmentQueryObject
    on QueryBuilder<MnemonicAttachment, MnemonicAttachment, QFilterCondition> {}
