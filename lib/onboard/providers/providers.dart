import 'package:com_uikit/onboard/models/onboard_state_model.dart';
import 'package:com_uikit/onboard/state/on_board_state.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

final onBoardStateProvider =
    StateNotifierProvider<OnBoardStateNotifier, OnBoardState>(
  (ref) {
    final onBoardStateNotifier = OnBoardStateNotifier();
    return onBoardStateNotifier;
  },
);
