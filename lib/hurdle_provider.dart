import 'dart:math';
import 'package:flutter/foundation.dart';
import 'package:english_words/english_words.dart' as words;
import 'wordle.dart';

class HurdleProvider extends ChangeNotifier {
  final random = Random.secure();
  List<String> totalWords = [];
  List<String> rowInputs = [];
  List<String> excludedLetter = [];
  List<Wordle> hurdleBoard = [];
  String targetWord = '';
  int count = 0;
  int index = 0;
  final letterPerRow = 5;
  final totalAttempted = 6;
  int attempts = 0;
  bool wins = false;

  bool get shouldCheckForAnswer => rowInputs.length == letterPerRow;

  bool get noAttemptsLeft => attempts == totalAttempted;

  init() {
    totalWords = words.all.where((element) => element.length == 5).toList();
    generateBoard();
    generateRandomWord();
  }

  generateBoard() {
    hurdleBoard = List.generate(30, (index) => Wordle(letter: ''));
  }

  generateRandomWord() {
    targetWord = totalWords[random.nextInt(totalWords.length)].toLowerCase();
    print(targetWord);
  }

  bool get isAvalidWord =>
      totalWords.contains(rowInputs.join('').toLowerCase());

  inputLetter(String letter) {
    if (count < letterPerRow) {
      count++;
      rowInputs.add(letter);
      hurdleBoard[index] = Wordle(letter: letter);
      index++;
      print(rowInputs);
      notifyListeners();
    }
  }

  void deleteLetter() {
    if (rowInputs.isNotEmpty) {
      rowInputs.removeAt(rowInputs.length - 1);
      print(rowInputs);
    }
    if (count > 0) {
      hurdleBoard[index - 1] = Wordle(letter: '');
      count--;
      index--;
    }
    notifyListeners();
  }

  void checkAnswer() {
    var input = rowInputs.join('').toLowerCase();
    if (targetWord == input) {
      wins = true;
      notifyListeners();
      return;
    } else {
      _markLetterOnBoard();
      if (attempts < totalAttempted) {
        _goToNextRow();
        notifyListeners();
      }
    }
  }
  void _markLetterOnBoard() {
    final int currentRowStartIndex = index - letterPerRow;

    for (int i = 0; i < letterPerRow; i++) {
      final int boardCellIndex = currentRowStartIndex + i;
      final String guessedLetter = hurdleBoard[boardCellIndex].letter.toLowerCase();
      if (targetWord[i] == guessedLetter) {
        hurdleBoard[boardCellIndex].existsInTargetAndCorrectPosition = true;
      } else if (targetWord.contains(guessedLetter)) {
        hurdleBoard[boardCellIndex].existsInTarget = true;
      } else {
        hurdleBoard[boardCellIndex].doesNotExistsInTarget = true;
        if (!excludedLetter.contains(guessedLetter.toUpperCase())) {
          excludedLetter.add(guessedLetter.toUpperCase());
        }
      }
    }
    notifyListeners();
  }

  void _goToNextRow() {
    attempts++;
    count = 0;
    rowInputs.clear();
  }

  reset() {
    count = 0;
    index = 0;
    rowInputs.clear();
    hurdleBoard.clear();
    excludedLetter.clear();
    attempts = 0;
    wins = false;
    targetWord = '';
    generateBoard();
    generateRandomWord();
    notifyListeners();
  }
}
