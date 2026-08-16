// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'game_save.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetGameSaveCollection on Isar {
  IsarCollection<GameSave> get gameSaves => this.collection();
}

final GameSaveSchema = CollectionSchema(
  name: r'GameSave',
  id: int.parse('-2957817159186665000'),
  properties: {
    r'appliedBoardReorgs': PropertySchema(
      id: 0,
      name: r'appliedBoardReorgs',
      type: IsarType.stringList,
    ),
    r'boardConnections': PropertySchema(
      id: 1,
      name: r'boardConnections',
      type: IsarType.objectList,

      target: r'BoardConnection',
    ),
    r'boardPins': PropertySchema(
      id: 2,
      name: r'boardPins',
      type: IsarType.objectList,

      target: r'BoardPin',
    ),
    r'currentChapter': PropertySchema(
      id: 3,
      name: r'currentChapter',
      type: IsarType.long,
    ),
    r'dialogueChoicesMade': PropertySchema(
      id: 4,
      name: r'dialogueChoicesMade',
      type: IsarType.objectList,

      target: r'StringStringEntry',
    ),
    r'hintTiersUsedPerPuzzle': PropertySchema(
      id: 5,
      name: r'hintTiersUsedPerPuzzle',
      type: IsarType.objectList,

      target: r'StringIntEntry',
    ),
    r'lastActiveScreen': PropertySchema(
      id: 6,
      name: r'lastActiveScreen',
      type: IsarType.string,
    ),
    r'setFlags': PropertySchema(
      id: 7,
      name: r'setFlags',
      type: IsarType.stringList,
    ),
    r'unlockedDevices': PropertySchema(
      id: 8,
      name: r'unlockedDevices',
      type: IsarType.stringList,
    ),
    r'viewedNodeIds': PropertySchema(
      id: 9,
      name: r'viewedNodeIds',
      type: IsarType.stringList,
    ),
  },

  estimateSize: _gameSaveEstimateSize,
  serialize: _gameSaveSerialize,
  deserialize: _gameSaveDeserialize,
  deserializeProp: _gameSaveDeserializeProp,
  idName: r'id',
  indexes: {},
  links: {},
  embeddedSchemas: {
    r'BoardPin': BoardPinSchema,
    r'BoardConnection': BoardConnectionSchema,
    r'StringStringEntry': StringStringEntrySchema,
    r'StringIntEntry': StringIntEntrySchema,
  },

  getId: _gameSaveGetId,
  getLinks: _gameSaveGetLinks,
  attach: _gameSaveAttach,
  version: '3.3.2',
);

int _gameSaveEstimateSize(
  GameSave object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.appliedBoardReorgs.length * 3;
  {
    for (var i = 0; i < object.appliedBoardReorgs.length; i++) {
      final value = object.appliedBoardReorgs[i];
      bytesCount += value.length * 3;
    }
  }
  bytesCount += 3 + object.boardConnections.length * 3;
  {
    final offsets = allOffsets[BoardConnection]!;
    for (var i = 0; i < object.boardConnections.length; i++) {
      final value = object.boardConnections[i];
      bytesCount += BoardConnectionSchema.estimateSize(
        value,
        offsets,
        allOffsets,
      );
    }
  }
  bytesCount += 3 + object.boardPins.length * 3;
  {
    final offsets = allOffsets[BoardPin]!;
    for (var i = 0; i < object.boardPins.length; i++) {
      final value = object.boardPins[i];
      bytesCount += BoardPinSchema.estimateSize(value, offsets, allOffsets);
    }
  }
  bytesCount += 3 + object.dialogueChoicesMade.length * 3;
  {
    final offsets = allOffsets[StringStringEntry]!;
    for (var i = 0; i < object.dialogueChoicesMade.length; i++) {
      final value = object.dialogueChoicesMade[i];
      bytesCount += StringStringEntrySchema.estimateSize(
        value,
        offsets,
        allOffsets,
      );
    }
  }
  bytesCount += 3 + object.hintTiersUsedPerPuzzle.length * 3;
  {
    final offsets = allOffsets[StringIntEntry]!;
    for (var i = 0; i < object.hintTiersUsedPerPuzzle.length; i++) {
      final value = object.hintTiersUsedPerPuzzle[i];
      bytesCount += StringIntEntrySchema.estimateSize(
        value,
        offsets,
        allOffsets,
      );
    }
  }
  bytesCount += 3 + object.lastActiveScreen.length * 3;
  bytesCount += 3 + object.setFlags.length * 3;
  {
    for (var i = 0; i < object.setFlags.length; i++) {
      final value = object.setFlags[i];
      bytesCount += value.length * 3;
    }
  }
  bytesCount += 3 + object.unlockedDevices.length * 3;
  {
    for (var i = 0; i < object.unlockedDevices.length; i++) {
      final value = object.unlockedDevices[i];
      bytesCount += value.length * 3;
    }
  }
  bytesCount += 3 + object.viewedNodeIds.length * 3;
  {
    for (var i = 0; i < object.viewedNodeIds.length; i++) {
      final value = object.viewedNodeIds[i];
      bytesCount += value.length * 3;
    }
  }
  return bytesCount;
}

void _gameSaveSerialize(
  GameSave object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeStringList(offsets[0], object.appliedBoardReorgs);
  writer.writeObjectList<BoardConnection>(
    offsets[1],
    allOffsets,
    BoardConnectionSchema.serialize,
    object.boardConnections,
  );
  writer.writeObjectList<BoardPin>(
    offsets[2],
    allOffsets,
    BoardPinSchema.serialize,
    object.boardPins,
  );
  writer.writeLong(offsets[3], object.currentChapter);
  writer.writeObjectList<StringStringEntry>(
    offsets[4],
    allOffsets,
    StringStringEntrySchema.serialize,
    object.dialogueChoicesMade,
  );
  writer.writeObjectList<StringIntEntry>(
    offsets[5],
    allOffsets,
    StringIntEntrySchema.serialize,
    object.hintTiersUsedPerPuzzle,
  );
  writer.writeString(offsets[6], object.lastActiveScreen);
  writer.writeStringList(offsets[7], object.setFlags);
  writer.writeStringList(offsets[8], object.unlockedDevices);
  writer.writeStringList(offsets[9], object.viewedNodeIds);
}

GameSave _gameSaveDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = GameSave();
  object.appliedBoardReorgs = reader.readStringList(offsets[0]) ?? [];
  object.boardConnections =
      reader.readObjectList<BoardConnection>(
        offsets[1],
        BoardConnectionSchema.deserialize,
        allOffsets,
        BoardConnection(),
      ) ??
      [];
  object.boardPins =
      reader.readObjectList<BoardPin>(
        offsets[2],
        BoardPinSchema.deserialize,
        allOffsets,
        BoardPin(),
      ) ??
      [];
  object.currentChapter = reader.readLong(offsets[3]);
  object.dialogueChoicesMade =
      reader.readObjectList<StringStringEntry>(
        offsets[4],
        StringStringEntrySchema.deserialize,
        allOffsets,
        StringStringEntry(),
      ) ??
      [];
  object.hintTiersUsedPerPuzzle =
      reader.readObjectList<StringIntEntry>(
        offsets[5],
        StringIntEntrySchema.deserialize,
        allOffsets,
        StringIntEntry(),
      ) ??
      [];
  object.id = id;
  object.lastActiveScreen = reader.readString(offsets[6]);
  object.setFlags = reader.readStringList(offsets[7]) ?? [];
  object.unlockedDevices = reader.readStringList(offsets[8]) ?? [];
  object.viewedNodeIds = reader.readStringList(offsets[9]) ?? [];
  return object;
}

P _gameSaveDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readStringList(offset) ?? []) as P;
    case 1:
      return (reader.readObjectList<BoardConnection>(
                offset,
                BoardConnectionSchema.deserialize,
                allOffsets,
                BoardConnection(),
              ) ??
              [])
          as P;
    case 2:
      return (reader.readObjectList<BoardPin>(
                offset,
                BoardPinSchema.deserialize,
                allOffsets,
                BoardPin(),
              ) ??
              [])
          as P;
    case 3:
      return (reader.readLong(offset)) as P;
    case 4:
      return (reader.readObjectList<StringStringEntry>(
                offset,
                StringStringEntrySchema.deserialize,
                allOffsets,
                StringStringEntry(),
              ) ??
              [])
          as P;
    case 5:
      return (reader.readObjectList<StringIntEntry>(
                offset,
                StringIntEntrySchema.deserialize,
                allOffsets,
                StringIntEntry(),
              ) ??
              [])
          as P;
    case 6:
      return (reader.readString(offset)) as P;
    case 7:
      return (reader.readStringList(offset) ?? []) as P;
    case 8:
      return (reader.readStringList(offset) ?? []) as P;
    case 9:
      return (reader.readStringList(offset) ?? []) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _gameSaveGetId(GameSave object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _gameSaveGetLinks(GameSave object) {
  return [];
}

void _gameSaveAttach(IsarCollection<dynamic> col, Id id, GameSave object) {
  object.id = id;
}

extension GameSaveQueryWhereSort on QueryBuilder<GameSave, GameSave, QWhere> {
  QueryBuilder<GameSave, GameSave, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension GameSaveQueryWhere on QueryBuilder<GameSave, GameSave, QWhereClause> {
  QueryBuilder<GameSave, GameSave, QAfterWhereClause> idEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(lower: id, upper: id));
    });
  }

  QueryBuilder<GameSave, GameSave, QAfterWhereClause> idNotEqualTo(Id id) {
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

  QueryBuilder<GameSave, GameSave, QAfterWhereClause> idGreaterThan(
    Id id, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<GameSave, GameSave, QAfterWhereClause> idLessThan(
    Id id, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<GameSave, GameSave, QAfterWhereClause> idBetween(
    Id lowerId,
    Id upperId, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.between(
          lower: lowerId,
          includeLower: includeLower,
          upper: upperId,
          includeUpper: includeUpper,
        ),
      );
    });
  }
}

extension GameSaveQueryFilter
    on QueryBuilder<GameSave, GameSave, QFilterCondition> {
  QueryBuilder<GameSave, GameSave, QAfterFilterCondition>
  appliedBoardReorgsElementEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'appliedBoardReorgs',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GameSave, GameSave, QAfterFilterCondition>
  appliedBoardReorgsElementGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'appliedBoardReorgs',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GameSave, GameSave, QAfterFilterCondition>
  appliedBoardReorgsElementLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'appliedBoardReorgs',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GameSave, GameSave, QAfterFilterCondition>
  appliedBoardReorgsElementBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'appliedBoardReorgs',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GameSave, GameSave, QAfterFilterCondition>
  appliedBoardReorgsElementStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'appliedBoardReorgs',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GameSave, GameSave, QAfterFilterCondition>
  appliedBoardReorgsElementEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'appliedBoardReorgs',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GameSave, GameSave, QAfterFilterCondition>
  appliedBoardReorgsElementContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'appliedBoardReorgs',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GameSave, GameSave, QAfterFilterCondition>
  appliedBoardReorgsElementMatches(
    String pattern, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'appliedBoardReorgs',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GameSave, GameSave, QAfterFilterCondition>
  appliedBoardReorgsElementIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'appliedBoardReorgs', value: ''),
      );
    });
  }

  QueryBuilder<GameSave, GameSave, QAfterFilterCondition>
  appliedBoardReorgsElementIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'appliedBoardReorgs', value: ''),
      );
    });
  }

  QueryBuilder<GameSave, GameSave, QAfterFilterCondition>
  appliedBoardReorgsLengthEqualTo(int length) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'appliedBoardReorgs',
        length,
        true,
        length,
        true,
      );
    });
  }

  QueryBuilder<GameSave, GameSave, QAfterFilterCondition>
  appliedBoardReorgsIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(r'appliedBoardReorgs', 0, true, 0, true);
    });
  }

  QueryBuilder<GameSave, GameSave, QAfterFilterCondition>
  appliedBoardReorgsIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(r'appliedBoardReorgs', 0, false, 999999, true);
    });
  }

  QueryBuilder<GameSave, GameSave, QAfterFilterCondition>
  appliedBoardReorgsLengthLessThan(int length, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(r'appliedBoardReorgs', 0, true, length, include);
    });
  }

  QueryBuilder<GameSave, GameSave, QAfterFilterCondition>
  appliedBoardReorgsLengthGreaterThan(int length, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'appliedBoardReorgs',
        length,
        include,
        999999,
        true,
      );
    });
  }

  QueryBuilder<GameSave, GameSave, QAfterFilterCondition>
  appliedBoardReorgsLengthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'appliedBoardReorgs',
        lower,
        includeLower,
        upper,
        includeUpper,
      );
    });
  }

  QueryBuilder<GameSave, GameSave, QAfterFilterCondition>
  boardConnectionsLengthEqualTo(int length) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(r'boardConnections', length, true, length, true);
    });
  }

  QueryBuilder<GameSave, GameSave, QAfterFilterCondition>
  boardConnectionsIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(r'boardConnections', 0, true, 0, true);
    });
  }

  QueryBuilder<GameSave, GameSave, QAfterFilterCondition>
  boardConnectionsIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(r'boardConnections', 0, false, 999999, true);
    });
  }

  QueryBuilder<GameSave, GameSave, QAfterFilterCondition>
  boardConnectionsLengthLessThan(int length, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(r'boardConnections', 0, true, length, include);
    });
  }

  QueryBuilder<GameSave, GameSave, QAfterFilterCondition>
  boardConnectionsLengthGreaterThan(int length, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'boardConnections',
        length,
        include,
        999999,
        true,
      );
    });
  }

  QueryBuilder<GameSave, GameSave, QAfterFilterCondition>
  boardConnectionsLengthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'boardConnections',
        lower,
        includeLower,
        upper,
        includeUpper,
      );
    });
  }

  QueryBuilder<GameSave, GameSave, QAfterFilterCondition>
  boardPinsLengthEqualTo(int length) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(r'boardPins', length, true, length, true);
    });
  }

  QueryBuilder<GameSave, GameSave, QAfterFilterCondition> boardPinsIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(r'boardPins', 0, true, 0, true);
    });
  }

  QueryBuilder<GameSave, GameSave, QAfterFilterCondition>
  boardPinsIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(r'boardPins', 0, false, 999999, true);
    });
  }

  QueryBuilder<GameSave, GameSave, QAfterFilterCondition>
  boardPinsLengthLessThan(int length, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(r'boardPins', 0, true, length, include);
    });
  }

  QueryBuilder<GameSave, GameSave, QAfterFilterCondition>
  boardPinsLengthGreaterThan(int length, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(r'boardPins', length, include, 999999, true);
    });
  }

  QueryBuilder<GameSave, GameSave, QAfterFilterCondition>
  boardPinsLengthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'boardPins',
        lower,
        includeLower,
        upper,
        includeUpper,
      );
    });
  }

  QueryBuilder<GameSave, GameSave, QAfterFilterCondition> currentChapterEqualTo(
    int value,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'currentChapter', value: value),
      );
    });
  }

  QueryBuilder<GameSave, GameSave, QAfterFilterCondition>
  currentChapterGreaterThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'currentChapter',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<GameSave, GameSave, QAfterFilterCondition>
  currentChapterLessThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'currentChapter',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<GameSave, GameSave, QAfterFilterCondition> currentChapterBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'currentChapter',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<GameSave, GameSave, QAfterFilterCondition>
  dialogueChoicesMadeLengthEqualTo(int length) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'dialogueChoicesMade',
        length,
        true,
        length,
        true,
      );
    });
  }

  QueryBuilder<GameSave, GameSave, QAfterFilterCondition>
  dialogueChoicesMadeIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(r'dialogueChoicesMade', 0, true, 0, true);
    });
  }

  QueryBuilder<GameSave, GameSave, QAfterFilterCondition>
  dialogueChoicesMadeIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(r'dialogueChoicesMade', 0, false, 999999, true);
    });
  }

  QueryBuilder<GameSave, GameSave, QAfterFilterCondition>
  dialogueChoicesMadeLengthLessThan(int length, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(r'dialogueChoicesMade', 0, true, length, include);
    });
  }

  QueryBuilder<GameSave, GameSave, QAfterFilterCondition>
  dialogueChoicesMadeLengthGreaterThan(int length, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'dialogueChoicesMade',
        length,
        include,
        999999,
        true,
      );
    });
  }

  QueryBuilder<GameSave, GameSave, QAfterFilterCondition>
  dialogueChoicesMadeLengthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'dialogueChoicesMade',
        lower,
        includeLower,
        upper,
        includeUpper,
      );
    });
  }

  QueryBuilder<GameSave, GameSave, QAfterFilterCondition>
  hintTiersUsedPerPuzzleLengthEqualTo(int length) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'hintTiersUsedPerPuzzle',
        length,
        true,
        length,
        true,
      );
    });
  }

  QueryBuilder<GameSave, GameSave, QAfterFilterCondition>
  hintTiersUsedPerPuzzleIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(r'hintTiersUsedPerPuzzle', 0, true, 0, true);
    });
  }

  QueryBuilder<GameSave, GameSave, QAfterFilterCondition>
  hintTiersUsedPerPuzzleIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'hintTiersUsedPerPuzzle',
        0,
        false,
        999999,
        true,
      );
    });
  }

  QueryBuilder<GameSave, GameSave, QAfterFilterCondition>
  hintTiersUsedPerPuzzleLengthLessThan(int length, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'hintTiersUsedPerPuzzle',
        0,
        true,
        length,
        include,
      );
    });
  }

  QueryBuilder<GameSave, GameSave, QAfterFilterCondition>
  hintTiersUsedPerPuzzleLengthGreaterThan(int length, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'hintTiersUsedPerPuzzle',
        length,
        include,
        999999,
        true,
      );
    });
  }

  QueryBuilder<GameSave, GameSave, QAfterFilterCondition>
  hintTiersUsedPerPuzzleLengthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'hintTiersUsedPerPuzzle',
        lower,
        includeLower,
        upper,
        includeUpper,
      );
    });
  }

  QueryBuilder<GameSave, GameSave, QAfterFilterCondition> idEqualTo(Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'id', value: value),
      );
    });
  }

  QueryBuilder<GameSave, GameSave, QAfterFilterCondition> idGreaterThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'id',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<GameSave, GameSave, QAfterFilterCondition> idLessThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'id',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<GameSave, GameSave, QAfterFilterCondition> idBetween(
    Id lower,
    Id upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'id',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<GameSave, GameSave, QAfterFilterCondition>
  lastActiveScreenEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'lastActiveScreen',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GameSave, GameSave, QAfterFilterCondition>
  lastActiveScreenGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'lastActiveScreen',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GameSave, GameSave, QAfterFilterCondition>
  lastActiveScreenLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'lastActiveScreen',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GameSave, GameSave, QAfterFilterCondition>
  lastActiveScreenBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'lastActiveScreen',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GameSave, GameSave, QAfterFilterCondition>
  lastActiveScreenStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'lastActiveScreen',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GameSave, GameSave, QAfterFilterCondition>
  lastActiveScreenEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'lastActiveScreen',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GameSave, GameSave, QAfterFilterCondition>
  lastActiveScreenContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'lastActiveScreen',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GameSave, GameSave, QAfterFilterCondition>
  lastActiveScreenMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'lastActiveScreen',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GameSave, GameSave, QAfterFilterCondition>
  lastActiveScreenIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'lastActiveScreen', value: ''),
      );
    });
  }

  QueryBuilder<GameSave, GameSave, QAfterFilterCondition>
  lastActiveScreenIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'lastActiveScreen', value: ''),
      );
    });
  }

  QueryBuilder<GameSave, GameSave, QAfterFilterCondition>
  setFlagsElementEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'setFlags',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GameSave, GameSave, QAfterFilterCondition>
  setFlagsElementGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'setFlags',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GameSave, GameSave, QAfterFilterCondition>
  setFlagsElementLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'setFlags',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GameSave, GameSave, QAfterFilterCondition>
  setFlagsElementBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'setFlags',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GameSave, GameSave, QAfterFilterCondition>
  setFlagsElementStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'setFlags',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GameSave, GameSave, QAfterFilterCondition>
  setFlagsElementEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'setFlags',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GameSave, GameSave, QAfterFilterCondition>
  setFlagsElementContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'setFlags',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GameSave, GameSave, QAfterFilterCondition>
  setFlagsElementMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'setFlags',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GameSave, GameSave, QAfterFilterCondition>
  setFlagsElementIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'setFlags', value: ''),
      );
    });
  }

  QueryBuilder<GameSave, GameSave, QAfterFilterCondition>
  setFlagsElementIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'setFlags', value: ''),
      );
    });
  }

  QueryBuilder<GameSave, GameSave, QAfterFilterCondition> setFlagsLengthEqualTo(
    int length,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(r'setFlags', length, true, length, true);
    });
  }

  QueryBuilder<GameSave, GameSave, QAfterFilterCondition> setFlagsIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(r'setFlags', 0, true, 0, true);
    });
  }

  QueryBuilder<GameSave, GameSave, QAfterFilterCondition> setFlagsIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(r'setFlags', 0, false, 999999, true);
    });
  }

  QueryBuilder<GameSave, GameSave, QAfterFilterCondition>
  setFlagsLengthLessThan(int length, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(r'setFlags', 0, true, length, include);
    });
  }

  QueryBuilder<GameSave, GameSave, QAfterFilterCondition>
  setFlagsLengthGreaterThan(int length, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(r'setFlags', length, include, 999999, true);
    });
  }

  QueryBuilder<GameSave, GameSave, QAfterFilterCondition> setFlagsLengthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'setFlags',
        lower,
        includeLower,
        upper,
        includeUpper,
      );
    });
  }

  QueryBuilder<GameSave, GameSave, QAfterFilterCondition>
  unlockedDevicesElementEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'unlockedDevices',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GameSave, GameSave, QAfterFilterCondition>
  unlockedDevicesElementGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'unlockedDevices',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GameSave, GameSave, QAfterFilterCondition>
  unlockedDevicesElementLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'unlockedDevices',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GameSave, GameSave, QAfterFilterCondition>
  unlockedDevicesElementBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'unlockedDevices',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GameSave, GameSave, QAfterFilterCondition>
  unlockedDevicesElementStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'unlockedDevices',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GameSave, GameSave, QAfterFilterCondition>
  unlockedDevicesElementEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'unlockedDevices',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GameSave, GameSave, QAfterFilterCondition>
  unlockedDevicesElementContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'unlockedDevices',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GameSave, GameSave, QAfterFilterCondition>
  unlockedDevicesElementMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'unlockedDevices',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GameSave, GameSave, QAfterFilterCondition>
  unlockedDevicesElementIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'unlockedDevices', value: ''),
      );
    });
  }

  QueryBuilder<GameSave, GameSave, QAfterFilterCondition>
  unlockedDevicesElementIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'unlockedDevices', value: ''),
      );
    });
  }

  QueryBuilder<GameSave, GameSave, QAfterFilterCondition>
  unlockedDevicesLengthEqualTo(int length) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(r'unlockedDevices', length, true, length, true);
    });
  }

  QueryBuilder<GameSave, GameSave, QAfterFilterCondition>
  unlockedDevicesIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(r'unlockedDevices', 0, true, 0, true);
    });
  }

  QueryBuilder<GameSave, GameSave, QAfterFilterCondition>
  unlockedDevicesIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(r'unlockedDevices', 0, false, 999999, true);
    });
  }

  QueryBuilder<GameSave, GameSave, QAfterFilterCondition>
  unlockedDevicesLengthLessThan(int length, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(r'unlockedDevices', 0, true, length, include);
    });
  }

  QueryBuilder<GameSave, GameSave, QAfterFilterCondition>
  unlockedDevicesLengthGreaterThan(int length, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'unlockedDevices',
        length,
        include,
        999999,
        true,
      );
    });
  }

  QueryBuilder<GameSave, GameSave, QAfterFilterCondition>
  unlockedDevicesLengthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'unlockedDevices',
        lower,
        includeLower,
        upper,
        includeUpper,
      );
    });
  }

  QueryBuilder<GameSave, GameSave, QAfterFilterCondition>
  viewedNodeIdsElementEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'viewedNodeIds',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GameSave, GameSave, QAfterFilterCondition>
  viewedNodeIdsElementGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'viewedNodeIds',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GameSave, GameSave, QAfterFilterCondition>
  viewedNodeIdsElementLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'viewedNodeIds',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GameSave, GameSave, QAfterFilterCondition>
  viewedNodeIdsElementBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'viewedNodeIds',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GameSave, GameSave, QAfterFilterCondition>
  viewedNodeIdsElementStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'viewedNodeIds',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GameSave, GameSave, QAfterFilterCondition>
  viewedNodeIdsElementEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'viewedNodeIds',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GameSave, GameSave, QAfterFilterCondition>
  viewedNodeIdsElementContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'viewedNodeIds',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GameSave, GameSave, QAfterFilterCondition>
  viewedNodeIdsElementMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'viewedNodeIds',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<GameSave, GameSave, QAfterFilterCondition>
  viewedNodeIdsElementIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'viewedNodeIds', value: ''),
      );
    });
  }

  QueryBuilder<GameSave, GameSave, QAfterFilterCondition>
  viewedNodeIdsElementIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'viewedNodeIds', value: ''),
      );
    });
  }

  QueryBuilder<GameSave, GameSave, QAfterFilterCondition>
  viewedNodeIdsLengthEqualTo(int length) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(r'viewedNodeIds', length, true, length, true);
    });
  }

  QueryBuilder<GameSave, GameSave, QAfterFilterCondition>
  viewedNodeIdsIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(r'viewedNodeIds', 0, true, 0, true);
    });
  }

  QueryBuilder<GameSave, GameSave, QAfterFilterCondition>
  viewedNodeIdsIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(r'viewedNodeIds', 0, false, 999999, true);
    });
  }

  QueryBuilder<GameSave, GameSave, QAfterFilterCondition>
  viewedNodeIdsLengthLessThan(int length, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(r'viewedNodeIds', 0, true, length, include);
    });
  }

  QueryBuilder<GameSave, GameSave, QAfterFilterCondition>
  viewedNodeIdsLengthGreaterThan(int length, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(r'viewedNodeIds', length, include, 999999, true);
    });
  }

  QueryBuilder<GameSave, GameSave, QAfterFilterCondition>
  viewedNodeIdsLengthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'viewedNodeIds',
        lower,
        includeLower,
        upper,
        includeUpper,
      );
    });
  }
}

extension GameSaveQueryObject
    on QueryBuilder<GameSave, GameSave, QFilterCondition> {
  QueryBuilder<GameSave, GameSave, QAfterFilterCondition>
  boardConnectionsElement(FilterQuery<BoardConnection> q) {
    return QueryBuilder.apply(this, (query) {
      return query.object(q, r'boardConnections');
    });
  }

  QueryBuilder<GameSave, GameSave, QAfterFilterCondition> boardPinsElement(
    FilterQuery<BoardPin> q,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.object(q, r'boardPins');
    });
  }

  QueryBuilder<GameSave, GameSave, QAfterFilterCondition>
  dialogueChoicesMadeElement(FilterQuery<StringStringEntry> q) {
    return QueryBuilder.apply(this, (query) {
      return query.object(q, r'dialogueChoicesMade');
    });
  }

  QueryBuilder<GameSave, GameSave, QAfterFilterCondition>
  hintTiersUsedPerPuzzleElement(FilterQuery<StringIntEntry> q) {
    return QueryBuilder.apply(this, (query) {
      return query.object(q, r'hintTiersUsedPerPuzzle');
    });
  }
}

extension GameSaveQueryLinks
    on QueryBuilder<GameSave, GameSave, QFilterCondition> {}

extension GameSaveQuerySortBy on QueryBuilder<GameSave, GameSave, QSortBy> {
  QueryBuilder<GameSave, GameSave, QAfterSortBy> sortByCurrentChapter() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'currentChapter', Sort.asc);
    });
  }

  QueryBuilder<GameSave, GameSave, QAfterSortBy> sortByCurrentChapterDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'currentChapter', Sort.desc);
    });
  }

  QueryBuilder<GameSave, GameSave, QAfterSortBy> sortByLastActiveScreen() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastActiveScreen', Sort.asc);
    });
  }

  QueryBuilder<GameSave, GameSave, QAfterSortBy> sortByLastActiveScreenDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastActiveScreen', Sort.desc);
    });
  }
}

extension GameSaveQuerySortThenBy
    on QueryBuilder<GameSave, GameSave, QSortThenBy> {
  QueryBuilder<GameSave, GameSave, QAfterSortBy> thenByCurrentChapter() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'currentChapter', Sort.asc);
    });
  }

  QueryBuilder<GameSave, GameSave, QAfterSortBy> thenByCurrentChapterDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'currentChapter', Sort.desc);
    });
  }

  QueryBuilder<GameSave, GameSave, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<GameSave, GameSave, QAfterSortBy> thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<GameSave, GameSave, QAfterSortBy> thenByLastActiveScreen() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastActiveScreen', Sort.asc);
    });
  }

  QueryBuilder<GameSave, GameSave, QAfterSortBy> thenByLastActiveScreenDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastActiveScreen', Sort.desc);
    });
  }
}

extension GameSaveQueryWhereDistinct
    on QueryBuilder<GameSave, GameSave, QDistinct> {
  QueryBuilder<GameSave, GameSave, QDistinct> distinctByAppliedBoardReorgs() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'appliedBoardReorgs');
    });
  }

  QueryBuilder<GameSave, GameSave, QDistinct> distinctByCurrentChapter() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'currentChapter');
    });
  }

  QueryBuilder<GameSave, GameSave, QDistinct> distinctByLastActiveScreen({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(
        r'lastActiveScreen',
        caseSensitive: caseSensitive,
      );
    });
  }

  QueryBuilder<GameSave, GameSave, QDistinct> distinctBySetFlags() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'setFlags');
    });
  }

  QueryBuilder<GameSave, GameSave, QDistinct> distinctByUnlockedDevices() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'unlockedDevices');
    });
  }

  QueryBuilder<GameSave, GameSave, QDistinct> distinctByViewedNodeIds() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'viewedNodeIds');
    });
  }
}

extension GameSaveQueryProperty
    on QueryBuilder<GameSave, GameSave, QQueryProperty> {
  QueryBuilder<GameSave, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<GameSave, List<String>, QQueryOperations>
  appliedBoardReorgsProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'appliedBoardReorgs');
    });
  }

  QueryBuilder<GameSave, List<BoardConnection>, QQueryOperations>
  boardConnectionsProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'boardConnections');
    });
  }

  QueryBuilder<GameSave, List<BoardPin>, QQueryOperations> boardPinsProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'boardPins');
    });
  }

  QueryBuilder<GameSave, int, QQueryOperations> currentChapterProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'currentChapter');
    });
  }

  QueryBuilder<GameSave, List<StringStringEntry>, QQueryOperations>
  dialogueChoicesMadeProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'dialogueChoicesMade');
    });
  }

  QueryBuilder<GameSave, List<StringIntEntry>, QQueryOperations>
  hintTiersUsedPerPuzzleProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'hintTiersUsedPerPuzzle');
    });
  }

  QueryBuilder<GameSave, String, QQueryOperations> lastActiveScreenProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'lastActiveScreen');
    });
  }

  QueryBuilder<GameSave, List<String>, QQueryOperations> setFlagsProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'setFlags');
    });
  }

  QueryBuilder<GameSave, List<String>, QQueryOperations>
  unlockedDevicesProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'unlockedDevices');
    });
  }

  QueryBuilder<GameSave, List<String>, QQueryOperations>
  viewedNodeIdsProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'viewedNodeIds');
    });
  }
}

// **************************************************************************
// IsarEmbeddedGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

final BoardPinSchema = Schema(
  name: r'BoardPin',
  id: int.parse('-1508434191374679788'),
  properties: {
    r'label': PropertySchema(id: 0, name: r'label', type: IsarType.string),
    r'nodeId': PropertySchema(id: 1, name: r'nodeId', type: IsarType.string),
    r'x': PropertySchema(id: 2, name: r'x', type: IsarType.double),
    r'y': PropertySchema(id: 3, name: r'y', type: IsarType.double),
  },

  estimateSize: _boardPinEstimateSize,
  serialize: _boardPinSerialize,
  deserialize: _boardPinDeserialize,
  deserializeProp: _boardPinDeserializeProp,
);

int _boardPinEstimateSize(
  BoardPin object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.label.length * 3;
  bytesCount += 3 + object.nodeId.length * 3;
  return bytesCount;
}

void _boardPinSerialize(
  BoardPin object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeString(offsets[0], object.label);
  writer.writeString(offsets[1], object.nodeId);
  writer.writeDouble(offsets[2], object.x);
  writer.writeDouble(offsets[3], object.y);
}

BoardPin _boardPinDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = BoardPin();
  object.label = reader.readString(offsets[0]);
  object.nodeId = reader.readString(offsets[1]);
  object.x = reader.readDouble(offsets[2]);
  object.y = reader.readDouble(offsets[3]);
  return object;
}

P _boardPinDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readString(offset)) as P;
    case 1:
      return (reader.readString(offset)) as P;
    case 2:
      return (reader.readDouble(offset)) as P;
    case 3:
      return (reader.readDouble(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

extension BoardPinQueryFilter
    on QueryBuilder<BoardPin, BoardPin, QFilterCondition> {
  QueryBuilder<BoardPin, BoardPin, QAfterFilterCondition> labelEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'label',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<BoardPin, BoardPin, QAfterFilterCondition> labelGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'label',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<BoardPin, BoardPin, QAfterFilterCondition> labelLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'label',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<BoardPin, BoardPin, QAfterFilterCondition> labelBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'label',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<BoardPin, BoardPin, QAfterFilterCondition> labelStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'label',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<BoardPin, BoardPin, QAfterFilterCondition> labelEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'label',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<BoardPin, BoardPin, QAfterFilterCondition> labelContains(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'label',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<BoardPin, BoardPin, QAfterFilterCondition> labelMatches(
    String pattern, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'label',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<BoardPin, BoardPin, QAfterFilterCondition> labelIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'label', value: ''),
      );
    });
  }

  QueryBuilder<BoardPin, BoardPin, QAfterFilterCondition> labelIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'label', value: ''),
      );
    });
  }

  QueryBuilder<BoardPin, BoardPin, QAfterFilterCondition> nodeIdEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'nodeId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<BoardPin, BoardPin, QAfterFilterCondition> nodeIdGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'nodeId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<BoardPin, BoardPin, QAfterFilterCondition> nodeIdLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'nodeId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<BoardPin, BoardPin, QAfterFilterCondition> nodeIdBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'nodeId',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<BoardPin, BoardPin, QAfterFilterCondition> nodeIdStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'nodeId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<BoardPin, BoardPin, QAfterFilterCondition> nodeIdEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'nodeId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<BoardPin, BoardPin, QAfterFilterCondition> nodeIdContains(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'nodeId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<BoardPin, BoardPin, QAfterFilterCondition> nodeIdMatches(
    String pattern, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'nodeId',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<BoardPin, BoardPin, QAfterFilterCondition> nodeIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'nodeId', value: ''),
      );
    });
  }

  QueryBuilder<BoardPin, BoardPin, QAfterFilterCondition> nodeIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'nodeId', value: ''),
      );
    });
  }

  QueryBuilder<BoardPin, BoardPin, QAfterFilterCondition> xEqualTo(
    double value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'x', value: value, epsilon: epsilon),
      );
    });
  }

  QueryBuilder<BoardPin, BoardPin, QAfterFilterCondition> xGreaterThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'x',
          value: value,

          epsilon: epsilon,
        ),
      );
    });
  }

  QueryBuilder<BoardPin, BoardPin, QAfterFilterCondition> xLessThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'x',
          value: value,

          epsilon: epsilon,
        ),
      );
    });
  }

  QueryBuilder<BoardPin, BoardPin, QAfterFilterCondition> xBetween(
    double lower,
    double upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'x',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,

          epsilon: epsilon,
        ),
      );
    });
  }

  QueryBuilder<BoardPin, BoardPin, QAfterFilterCondition> yEqualTo(
    double value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'y', value: value, epsilon: epsilon),
      );
    });
  }

  QueryBuilder<BoardPin, BoardPin, QAfterFilterCondition> yGreaterThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'y',
          value: value,

          epsilon: epsilon,
        ),
      );
    });
  }

  QueryBuilder<BoardPin, BoardPin, QAfterFilterCondition> yLessThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'y',
          value: value,

          epsilon: epsilon,
        ),
      );
    });
  }

  QueryBuilder<BoardPin, BoardPin, QAfterFilterCondition> yBetween(
    double lower,
    double upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'y',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,

          epsilon: epsilon,
        ),
      );
    });
  }
}

extension BoardPinQueryObject
    on QueryBuilder<BoardPin, BoardPin, QFilterCondition> {}

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

final BoardConnectionSchema = Schema(
  name: r'BoardConnection',
  id: int.parse('2873387644552363416'),
  properties: {
    r'fromNodeId': PropertySchema(
      id: 0,
      name: r'fromNodeId',
      type: IsarType.string,
    ),
    r'toNodeId': PropertySchema(
      id: 1,
      name: r'toNodeId',
      type: IsarType.string,
    ),
  },

  estimateSize: _boardConnectionEstimateSize,
  serialize: _boardConnectionSerialize,
  deserialize: _boardConnectionDeserialize,
  deserializeProp: _boardConnectionDeserializeProp,
);

int _boardConnectionEstimateSize(
  BoardConnection object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.fromNodeId.length * 3;
  bytesCount += 3 + object.toNodeId.length * 3;
  return bytesCount;
}

void _boardConnectionSerialize(
  BoardConnection object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeString(offsets[0], object.fromNodeId);
  writer.writeString(offsets[1], object.toNodeId);
}

BoardConnection _boardConnectionDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = BoardConnection();
  object.fromNodeId = reader.readString(offsets[0]);
  object.toNodeId = reader.readString(offsets[1]);
  return object;
}

P _boardConnectionDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readString(offset)) as P;
    case 1:
      return (reader.readString(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

extension BoardConnectionQueryFilter
    on QueryBuilder<BoardConnection, BoardConnection, QFilterCondition> {
  QueryBuilder<BoardConnection, BoardConnection, QAfterFilterCondition>
  fromNodeIdEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'fromNodeId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<BoardConnection, BoardConnection, QAfterFilterCondition>
  fromNodeIdGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'fromNodeId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<BoardConnection, BoardConnection, QAfterFilterCondition>
  fromNodeIdLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'fromNodeId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<BoardConnection, BoardConnection, QAfterFilterCondition>
  fromNodeIdBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'fromNodeId',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<BoardConnection, BoardConnection, QAfterFilterCondition>
  fromNodeIdStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'fromNodeId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<BoardConnection, BoardConnection, QAfterFilterCondition>
  fromNodeIdEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'fromNodeId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<BoardConnection, BoardConnection, QAfterFilterCondition>
  fromNodeIdContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'fromNodeId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<BoardConnection, BoardConnection, QAfterFilterCondition>
  fromNodeIdMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'fromNodeId',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<BoardConnection, BoardConnection, QAfterFilterCondition>
  fromNodeIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'fromNodeId', value: ''),
      );
    });
  }

  QueryBuilder<BoardConnection, BoardConnection, QAfterFilterCondition>
  fromNodeIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'fromNodeId', value: ''),
      );
    });
  }

  QueryBuilder<BoardConnection, BoardConnection, QAfterFilterCondition>
  toNodeIdEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'toNodeId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<BoardConnection, BoardConnection, QAfterFilterCondition>
  toNodeIdGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'toNodeId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<BoardConnection, BoardConnection, QAfterFilterCondition>
  toNodeIdLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'toNodeId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<BoardConnection, BoardConnection, QAfterFilterCondition>
  toNodeIdBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'toNodeId',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<BoardConnection, BoardConnection, QAfterFilterCondition>
  toNodeIdStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'toNodeId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<BoardConnection, BoardConnection, QAfterFilterCondition>
  toNodeIdEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'toNodeId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<BoardConnection, BoardConnection, QAfterFilterCondition>
  toNodeIdContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'toNodeId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<BoardConnection, BoardConnection, QAfterFilterCondition>
  toNodeIdMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'toNodeId',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<BoardConnection, BoardConnection, QAfterFilterCondition>
  toNodeIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'toNodeId', value: ''),
      );
    });
  }

  QueryBuilder<BoardConnection, BoardConnection, QAfterFilterCondition>
  toNodeIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'toNodeId', value: ''),
      );
    });
  }
}

extension BoardConnectionQueryObject
    on QueryBuilder<BoardConnection, BoardConnection, QFilterCondition> {}

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

final StringStringEntrySchema = Schema(
  name: r'StringStringEntry',
  id: int.parse('8821605582615184845'),
  properties: {
    r'key': PropertySchema(id: 0, name: r'key', type: IsarType.string),
    r'value': PropertySchema(id: 1, name: r'value', type: IsarType.string),
  },

  estimateSize: _stringStringEntryEstimateSize,
  serialize: _stringStringEntrySerialize,
  deserialize: _stringStringEntryDeserialize,
  deserializeProp: _stringStringEntryDeserializeProp,
);

int _stringStringEntryEstimateSize(
  StringStringEntry object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.key.length * 3;
  bytesCount += 3 + object.value.length * 3;
  return bytesCount;
}

void _stringStringEntrySerialize(
  StringStringEntry object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeString(offsets[0], object.key);
  writer.writeString(offsets[1], object.value);
}

StringStringEntry _stringStringEntryDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = StringStringEntry();
  object.key = reader.readString(offsets[0]);
  object.value = reader.readString(offsets[1]);
  return object;
}

P _stringStringEntryDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readString(offset)) as P;
    case 1:
      return (reader.readString(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

extension StringStringEntryQueryFilter
    on QueryBuilder<StringStringEntry, StringStringEntry, QFilterCondition> {
  QueryBuilder<StringStringEntry, StringStringEntry, QAfterFilterCondition>
  keyEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'key',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<StringStringEntry, StringStringEntry, QAfterFilterCondition>
  keyGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'key',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<StringStringEntry, StringStringEntry, QAfterFilterCondition>
  keyLessThan(String value, {bool include = false, bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'key',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<StringStringEntry, StringStringEntry, QAfterFilterCondition>
  keyBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'key',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<StringStringEntry, StringStringEntry, QAfterFilterCondition>
  keyStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'key',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<StringStringEntry, StringStringEntry, QAfterFilterCondition>
  keyEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'key',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<StringStringEntry, StringStringEntry, QAfterFilterCondition>
  keyContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'key',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<StringStringEntry, StringStringEntry, QAfterFilterCondition>
  keyMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'key',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<StringStringEntry, StringStringEntry, QAfterFilterCondition>
  keyIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'key', value: ''),
      );
    });
  }

  QueryBuilder<StringStringEntry, StringStringEntry, QAfterFilterCondition>
  keyIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'key', value: ''),
      );
    });
  }

  QueryBuilder<StringStringEntry, StringStringEntry, QAfterFilterCondition>
  valueEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'value',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<StringStringEntry, StringStringEntry, QAfterFilterCondition>
  valueGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'value',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<StringStringEntry, StringStringEntry, QAfterFilterCondition>
  valueLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'value',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<StringStringEntry, StringStringEntry, QAfterFilterCondition>
  valueBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'value',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<StringStringEntry, StringStringEntry, QAfterFilterCondition>
  valueStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'value',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<StringStringEntry, StringStringEntry, QAfterFilterCondition>
  valueEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'value',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<StringStringEntry, StringStringEntry, QAfterFilterCondition>
  valueContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'value',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<StringStringEntry, StringStringEntry, QAfterFilterCondition>
  valueMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'value',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<StringStringEntry, StringStringEntry, QAfterFilterCondition>
  valueIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'value', value: ''),
      );
    });
  }

  QueryBuilder<StringStringEntry, StringStringEntry, QAfterFilterCondition>
  valueIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'value', value: ''),
      );
    });
  }
}

extension StringStringEntryQueryObject
    on QueryBuilder<StringStringEntry, StringStringEntry, QFilterCondition> {}

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

final StringIntEntrySchema = Schema(
  name: r'StringIntEntry',
  id: int.parse('1334667725950287304'),
  properties: {
    r'key': PropertySchema(id: 0, name: r'key', type: IsarType.string),
    r'value': PropertySchema(id: 1, name: r'value', type: IsarType.long),
  },

  estimateSize: _stringIntEntryEstimateSize,
  serialize: _stringIntEntrySerialize,
  deserialize: _stringIntEntryDeserialize,
  deserializeProp: _stringIntEntryDeserializeProp,
);

int _stringIntEntryEstimateSize(
  StringIntEntry object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.key.length * 3;
  return bytesCount;
}

void _stringIntEntrySerialize(
  StringIntEntry object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeString(offsets[0], object.key);
  writer.writeLong(offsets[1], object.value);
}

StringIntEntry _stringIntEntryDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = StringIntEntry();
  object.key = reader.readString(offsets[0]);
  object.value = reader.readLong(offsets[1]);
  return object;
}

P _stringIntEntryDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readString(offset)) as P;
    case 1:
      return (reader.readLong(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

extension StringIntEntryQueryFilter
    on QueryBuilder<StringIntEntry, StringIntEntry, QFilterCondition> {
  QueryBuilder<StringIntEntry, StringIntEntry, QAfterFilterCondition>
  keyEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'key',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<StringIntEntry, StringIntEntry, QAfterFilterCondition>
  keyGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'key',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<StringIntEntry, StringIntEntry, QAfterFilterCondition>
  keyLessThan(String value, {bool include = false, bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'key',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<StringIntEntry, StringIntEntry, QAfterFilterCondition>
  keyBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'key',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<StringIntEntry, StringIntEntry, QAfterFilterCondition>
  keyStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'key',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<StringIntEntry, StringIntEntry, QAfterFilterCondition>
  keyEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'key',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<StringIntEntry, StringIntEntry, QAfterFilterCondition>
  keyContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'key',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<StringIntEntry, StringIntEntry, QAfterFilterCondition>
  keyMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'key',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<StringIntEntry, StringIntEntry, QAfterFilterCondition>
  keyIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'key', value: ''),
      );
    });
  }

  QueryBuilder<StringIntEntry, StringIntEntry, QAfterFilterCondition>
  keyIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'key', value: ''),
      );
    });
  }

  QueryBuilder<StringIntEntry, StringIntEntry, QAfterFilterCondition>
  valueEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'value', value: value),
      );
    });
  }

  QueryBuilder<StringIntEntry, StringIntEntry, QAfterFilterCondition>
  valueGreaterThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'value',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<StringIntEntry, StringIntEntry, QAfterFilterCondition>
  valueLessThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'value',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<StringIntEntry, StringIntEntry, QAfterFilterCondition>
  valueBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'value',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }
}

extension StringIntEntryQueryObject
    on QueryBuilder<StringIntEntry, StringIntEntry, QFilterCondition> {}
