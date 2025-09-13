class Wordle {
  String letter;
  bool existsInTarget;
  bool doesNotExistsInTarget;
  bool existsInTargetAndCorrectPosition = false;

  Wordle({
    required this.letter,
    this.existsInTarget = false,
    this.doesNotExistsInTarget = false,
    this.existsInTargetAndCorrectPosition = false,
  });
}
