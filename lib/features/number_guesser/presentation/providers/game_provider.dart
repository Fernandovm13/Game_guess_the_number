import 'package:flutter/material.dart';

enum GameState {
  notStarted,
  playing,
  won,
  lost,
  contradiction,
}

class GameProvider extends ChangeNotifier {
  int _min = 1;
  int _max = 100;
  late int _guess;
  int _attempts = 0;
  final int _maxAttempts = 7;
  GameState _gameState = GameState.notStarted;

  int get min => _min;
  int get max => _max;
  int get guess => _guess;
  int get attempts => _attempts;
  int get maxAttempts => _maxAttempts;
  GameState get gameState => _gameState;

  void startGame() {
    _min = 1;
    _max = 100;
    _guess = (_min + _max) ~/ 2;
    _attempts = 1;
    _gameState = GameState.playing;
    notifyListeners();
  }

  void guessHigher() {
    if (_gameState != GameState.playing) return;

    _min = _guess + 1;
    _updateGuess();
  }

  void guessLower() {
    if (_gameState != GameState.playing) return;

    _max = _guess - 1;
    _updateGuess();
  }

  void guessCorrect() {
    if (_gameState != GameState.playing) return;

    _gameState = GameState.won;
    notifyListeners();
  }

  void _updateGuess() {
    // Check for contradiction
    if (_min > _max) {
      _gameState = GameState.contradiction;
      notifyListeners();
      return;
    }

    if (_attempts >= _maxAttempts) {
      _gameState = GameState.lost;
      notifyListeners();
      return;
    }

    _guess = (_min + _max) ~/ 2;
    _attempts++;
    notifyListeners();
  }

  void resetGame() {
    _gameState = GameState.notStarted;
    notifyListeners();
  }
}
