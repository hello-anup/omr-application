import 'package:flutter_test/flutter_test.dart';
import 'package:mobile/models/omr_result.dart';
import 'package:mobile/services/evaluation_service.dart';
void main() {
  test('Evaluation Service computes scores and respects of free mark for null answer key', () {
    const service = EvaluationService.instance;
    final answers = [
      const DetectedAnswer(
        questionNumber: 1,
        selectedOption: 'A',
        status: 'marked',
        confidenceGap: 1.0,
        scores: {},
      ),
      const DetectedAnswer(
        questionNumber: 2,
        selectedOption: 'B',
        status: 'marked',
        confidenceGap: 1.0,
        scores: {},
      ),
      const DetectedAnswer(
        questionNumber: 3,
        selectedOption: null,
        status: 'blank',
        confidenceGap: 1.0,
        scores: {},
      ),
      const DetectedAnswer(
        questionNumber: 4,
        selectedOption: 'C',
        status: 'marked',
        confidenceGap: 1.0,
        scores: {},
      ),
    ];
    final answerKey = {
      1: 'A', 
      2: 'C', 
      3: null, 
      4: 'C',
    };
    final result = service.evaluate(answers: answers, answerKey: answerKey);
    expect(result.totalQuestions, 4);
    expect(result.correctCount, 3); 
    expect(result.wrongCount, 1); 
    expect(result.blankCount, 0); 
    expect(result.score, 3);
    expect(result.percentage, 75.0);
  });
  test('Evaluation Service enforces single-key vs free-mark rules for multi-marked student sheets', () {
    const service = EvaluationService.instance;
    final answers = [
      const DetectedAnswer(
        questionNumber: 1,
        selectedOption: null,
        status: 'ambiguous',
        confidenceGap: 5.0,
        scores: {},
      ),
      const DetectedAnswer(
        questionNumber: 2,
        selectedOption: null,
        status: 'ambiguous',
        confidenceGap: 5.0,
        scores: {},
      ),
      const DetectedAnswer(
        questionNumber: 3,
        selectedOption: null,
        status: 'blank',
        confidenceGap: 2.0,
        scores: {},
      ),
    ];
    final answerKey = {
      1: 'A', 
      2: null, 
      3: 'B', 
    };
    final result = service.evaluate(answers: answers, answerKey: answerKey);
    expect(result.totalQuestions, 3);
    expect(result.correctCount, 1);
    expect(result.wrongCount, 1);
    expect(result.blankCount, 1);
    expect(result.score, 1);
  });
}
