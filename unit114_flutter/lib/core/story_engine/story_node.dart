import 'package:freezed_annotation/freezed_annotation.dart';

part 'story_node.freezed.dart';
part 'story_node.g.dart';

/// Node kinds authored in the story JSON (TRD §3).
enum NodeType {
  message,
  document,
  photo,
  audio,
  puzzle,
  choice,
  cutscene,
  @JsonValue('board_update')
  boardUpdate,
}

/// Gate that must pass before a node is visible/unlocked.
/// Empty lists mean "no requirement" → always satisfied.
@freezed
abstract class UnlockCondition with _$UnlockCondition {
  const factory UnlockCondition({
    @JsonKey(name: 'requires_flags') @Default([]) List<String> requiresFlags,
    @JsonKey(name: 'requires_nodes_viewed')
    @Default([]) List<String> requiresNodesViewed,
    @JsonKey(name: 'requires_devices')
    @Default([]) List<String> requiresDevices,
  }) = _UnlockCondition;

  factory UnlockCondition.fromJson(Map<String, dynamic> json) =>
      _$UnlockConditionFromJson(json);
}

/// A board pin declared as a side effect of viewing a node.
@freezed
abstract class BoardPinEffect with _$BoardPinEffect {
  const factory BoardPinEffect({
    required String label,
    @JsonKey(name: 'connects_to') @Default([]) List<String> connectsTo,
  }) = _BoardPinEffect;

  factory BoardPinEffect.fromJson(Map<String, dynamic> json) =>
      _$BoardPinEffectFromJson(json);
}

/// State mutations applied when a node is viewed (TRD §3).
@freezed
abstract class OnViewEffects with _$OnViewEffects {
  const factory OnViewEffects({
    @JsonKey(name: 'set_flags') @Default([]) List<String> setFlags,
    @JsonKey(name: 'unlock_nodes') @Default([]) List<String> unlockNodes,
    @JsonKey(name: 'unlock_devices') @Default([]) List<String> unlockDevices,
    @JsonKey(name: 'pin_to_board') BoardPinEffect? pinToBoard,
  }) = _OnViewEffects;

  factory OnViewEffects.fromJson(Map<String, dynamic> json) =>
      _$OnViewEffectsFromJson(json);
}

/// One narrative node in the graph. `content` and the app/thread routing
/// fields are optional because they only apply to certain node types.
@freezed
abstract class StoryNode with _$StoryNode {
  const factory StoryNode({
    @JsonKey(name: 'node_id') required String nodeId,
    required NodeType type,
    required String device,
    String? app,
    @JsonKey(name: 'thread_id') String? threadId,
    String? sender,
    String? content,
    int? chapter,
    @JsonKey(name: 'unlock_condition')
    @Default(UnlockCondition()) UnlockCondition unlockCondition,
    @JsonKey(name: 'on_view_effects')
    @Default(OnViewEffects()) OnViewEffects onViewEffects,
  }) = _StoryNode;

  factory StoryNode.fromJson(Map<String, dynamic> json) =>
      _$StoryNodeFromJson(json);
}
