// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'story_node.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UnlockCondition _$UnlockConditionFromJson(Map<String, dynamic> json) =>
    _UnlockCondition(
      requiresFlags:
          (json['requires_flags'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      requiresNodesViewed:
          (json['requires_nodes_viewed'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      requiresDevices:
          (json['requires_devices'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
    );

Map<String, dynamic> _$UnlockConditionToJson(_UnlockCondition instance) =>
    <String, dynamic>{
      'requires_flags': instance.requiresFlags,
      'requires_nodes_viewed': instance.requiresNodesViewed,
      'requires_devices': instance.requiresDevices,
    };

_BoardPinEffect _$BoardPinEffectFromJson(Map<String, dynamic> json) =>
    _BoardPinEffect(
      label: json['label'] as String,
      connectsTo:
          (json['connects_to'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
    );

Map<String, dynamic> _$BoardPinEffectToJson(_BoardPinEffect instance) =>
    <String, dynamic>{
      'label': instance.label,
      'connects_to': instance.connectsTo,
    };

_OnViewEffects _$OnViewEffectsFromJson(
  Map<String, dynamic> json,
) => _OnViewEffects(
  setFlags:
      (json['set_flags'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const [],
  unlockNodes:
      (json['unlock_nodes'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const [],
  unlockDevices:
      (json['unlock_devices'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const [],
  pinToBoard: json['pin_to_board'] == null
      ? null
      : BoardPinEffect.fromJson(json['pin_to_board'] as Map<String, dynamic>),
);

Map<String, dynamic> _$OnViewEffectsToJson(_OnViewEffects instance) =>
    <String, dynamic>{
      'set_flags': instance.setFlags,
      'unlock_nodes': instance.unlockNodes,
      'unlock_devices': instance.unlockDevices,
      'pin_to_board': instance.pinToBoard?.toJson(),
    };

_StoryNode _$StoryNodeFromJson(Map<String, dynamic> json) => _StoryNode(
  nodeId: json['node_id'] as String,
  type: $enumDecode(_$NodeTypeEnumMap, json['type']),
  device: json['device'] as String,
  app: json['app'] as String?,
  threadId: json['thread_id'] as String?,
  sender: json['sender'] as String?,
  content: json['content'] as String?,
  chapter: (json['chapter'] as num?)?.toInt(),
  unlockCondition: json['unlock_condition'] == null
      ? const UnlockCondition()
      : UnlockCondition.fromJson(
          json['unlock_condition'] as Map<String, dynamic>,
        ),
  onViewEffects: json['on_view_effects'] == null
      ? const OnViewEffects()
      : OnViewEffects.fromJson(json['on_view_effects'] as Map<String, dynamic>),
);

Map<String, dynamic> _$StoryNodeToJson(_StoryNode instance) =>
    <String, dynamic>{
      'node_id': instance.nodeId,
      'type': _$NodeTypeEnumMap[instance.type]!,
      'device': instance.device,
      'app': instance.app,
      'thread_id': instance.threadId,
      'sender': instance.sender,
      'content': instance.content,
      'chapter': instance.chapter,
      'unlock_condition': instance.unlockCondition.toJson(),
      'on_view_effects': instance.onViewEffects.toJson(),
    };

const _$NodeTypeEnumMap = {
  NodeType.message: 'message',
  NodeType.document: 'document',
  NodeType.photo: 'photo',
  NodeType.audio: 'audio',
  NodeType.puzzle: 'puzzle',
  NodeType.choice: 'choice',
  NodeType.cutscene: 'cutscene',
  NodeType.boardUpdate: 'board_update',
};
