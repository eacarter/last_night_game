import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';

enum GameAct {
  title,
  act1_wakeUp,       // Maya wakes up, can't find Marcus
  act2_streetSearch, // World map — visit locations, meet friends
  act3_phoneCalls,   // Anonymous calls mini-puzzle
  act4_workplace,    // Arrive at work — boss confrontation
  act5_truth,        // Coroner's office — final revelation
  epilogue,
}

enum PlayerFlag {
  heardFromTyrone,
  heardFromJasmine,
  heardFromDarius,
  calledMarcus3Times,
  ignoredFirstCall,
  answeredSecondCall,
  answeredThirdCall,
  bossConversationDone,
  corenerVisited,
  foundCarKeys,
  checkedLastTextFromMarcus,
}

class Clue {
  final String id;
  final String title;
  final String description;
  final String? imagePath;
  bool collected;

  Clue({
    required this.id,
    required this.title,
    required this.description,
    this.imagePath,
    this.collected = false,
  });
}

class GameState extends ChangeNotifier {
  GameAct _currentAct = GameAct.title;
  final Set<PlayerFlag> _flags = {};
  final List<Clue> _clues = [];
  int _phoneCallCount = 0;
  int _friendsSpokenTo = 0;
  String _playerName = 'Maya';
  bool _dialogOpen = false;

  // World map position
  double worldX = 0.5;
  double worldY = 0.7;

  GameAct get currentAct => _currentAct;
  Set<PlayerFlag> get flags => Set.unmodifiable(_flags);
  List<Clue> get clues => List.unmodifiable(_clues);
  int get phoneCallCount => _phoneCallCount;
  int get friendsSpokenTo => _friendsSpokenTo;
  String get playerName => _playerName;
  bool get dialogOpen => _dialogOpen;

  bool hasFlag(PlayerFlag flag) => _flags.contains(flag);

  void setFlag(PlayerFlag flag) {
    _flags.add(flag);
    notifyListeners();
  }

  void addClue(Clue clue) {
    if (!_clues.any((c) => c.id == clue.id)) {
      _clues.add(clue);
      notifyListeners();
    }
  }

  void advanceAct(GameAct act) {
    _currentAct = act;
    notifyListeners();
  }

  void incrementPhoneCall() {
    _phoneCallCount++;
    notifyListeners();
  }

  void incrementFriendsTalkedTo() {
    _friendsSpokenTo++;
    notifyListeners();
  }

  void setDialogOpen(bool open) {
    _dialogOpen = open;
    notifyListeners();
  }

  void updateWorldPosition(double x, double y) {
    worldX = x;
    worldY = y;
    notifyListeners();
  }

  bool get act2Complete =>
      hasFlag(PlayerFlag.heardFromTyrone) &&
      hasFlag(PlayerFlag.heardFromJasmine) &&
      hasFlag(PlayerFlag.heardFromDarius);

  bool get act3Complete =>
      hasFlag(PlayerFlag.answeredThirdCall) || _phoneCallCount >= 3;

  bool get canEnterWorkplace => act2Complete;
  bool get canReachCoroner => act3Complete && hasFlag(PlayerFlag.bossConversationDone);
}

class GameStateProvider extends InheritedNotifier<GameState> {
  const GameStateProvider({
    super.key,
    required GameState gameState,
    required super.child,
  }) : super(notifier: gameState);

  static GameState of(BuildContext context) {
    return context
        .dependOnInheritedWidgetOfExactType<GameStateProvider>()!
        .notifier!;
  }
}
