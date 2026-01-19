class QuizQuestion {
  final String text;
  final List<String> answers;

  const QuizQuestion(this.text, this.answers);

  List<String> get shuffledAnsewers {
    final shuffldList = List.of(answers);
    shuffldList.shuffle();
    return shuffldList;
  }
}
