import 'package:flutter_riverpod/flutter_riverpod.dart';

enum Dir { up, down, left, right }

class RobotGameState {
  final int rows;
  final int cols;
  final int robotR;
  final int robotC;
  final int goalR;
  final int goalC;
  final int steps;

  const RobotGameState({
    required this.rows,
    required this.cols,
    required this.robotR,
    required this.robotC,
    required this.goalR,
    required this.goalC,
    required this.steps,
  });

  bool get isComplete => robotR == goalR && robotC == goalC;

  RobotGameState copyWith({
    int? robotR,
    int? robotC,
    int? steps,
  }) {
    return RobotGameState(
      rows: rows,
      cols: cols,
      robotR: robotR ?? this.robotR,
      robotC: robotC ?? this.robotC,
      goalR: goalR,
      goalC: goalC,
      steps: steps ?? this.steps,
    );
  }
}

class RobotGameNotifier extends StateNotifier<RobotGameState> {
  RobotGameNotifier(): super(const RobotGameState(rows:6, cols:6, robotR:0, robotC:0, goalR:5, goalC:5, steps:0));

  void reset(){
    state = RobotGameState(rows: state.rows, cols: state.cols, robotR:0, robotC:0, goalR: state.goalR, goalC: state.goalC, steps:0);
  }

  void move(Dir dir){
    int r = state.robotR;
    int c = state.robotC;
    switch(dir){
      case Dir.up:
        if (r>0) r--;
        break;
      case Dir.down:
        if (r<state.rows-1) r++;
        break;
      case Dir.left:
        if (c>0) c--;
        break;
      case Dir.right:
        if (c<state.cols-1) c++;
        break;
    }
    state = state.copyWith(robotR: r, robotC: c, steps: state.steps+1);
  }

  int computeStars(){
    if (!state.isComplete) return 0;
    final s = state.steps;
    if (s <= 12) return 3;
    if (s <= 20) return 2;
    return 1;
  }
}

final robotGameProvider = StateNotifierProvider<RobotGameNotifier, RobotGameState>((ref) => RobotGameNotifier());
