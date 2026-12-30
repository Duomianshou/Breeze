import 'package:flutter/foundation.dart';

/// 右侧导航栏底部「筛选 / 分类」快捷按钮动作描述。
class RailFilterAction {
  const RailFilterAction({
    required this.tooltip,
    required this.selected,
    required this.onPressed,
  });

  final String tooltip;
  final bool selected;
  final VoidCallback onPressed;
}

/// 跨页面同步当前主 Tab（首页=0、云收藏=1、书架=2）的筛选按钮状态，
/// 供右侧导航栏底部固定快捷入口调用，避免遮挡内容区域。
class RailFilterRegistry {
  RailFilterRegistry._();

  static final ValueNotifier<Map<int, RailFilterAction>> slots =
      ValueNotifier<Map<int, RailFilterAction>>(
        const <int, RailFilterAction>{},
      );

  static void setSlot(int baseIndex, RailFilterAction? action) {
    final current = slots.value;
    final existing = current[baseIndex];
    if (action == null) {
      if (!current.containsKey(baseIndex)) return;
      final next = Map<int, RailFilterAction>.from(current)..remove(baseIndex);
      slots.value = next;
      return;
    }
    if (existing != null &&
        existing.tooltip == action.tooltip &&
        existing.selected == action.selected &&
        identical(existing.onPressed, action.onPressed)) {
      return;
    }
    final next = Map<int, RailFilterAction>.from(current);
    next[baseIndex] = action;
    slots.value = next;
  }
}
