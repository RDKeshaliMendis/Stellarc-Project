import 'package:flutter_test/flutter_test.dart';
import 'package:stellarc/models/quiz_question.dart';

void main() {

  /// test 1 - creating object with all fields
  test('should create QuizQuestion with all values', () {

    
    final question = QuizQuestion(
      question: "What is Mars known as?",
      imageUrl: "https://example.com/mars.jpg",
      options: ["Red Planet", "Blue Planet", "Gas Giant"],
      correctIndex: 0,
    );

   
    expect(question.question, "What is Mars known as?");
    expect(question.imageUrl, "https://example.com/mars.jpg");
    expect(question.options.length, 3);
    expect(question.correctIndex, 0);
  });

  /// test 2 - handle null imageUrl
  test('should allow null imageUrl', () {

    //arrange
    final question = QuizQuestion(
      question: "What is Earth?",
      imageUrl: null,
      options: ["Planet", "Star"],
      correctIndex: 0,
    );

    // assert
    expect(question.imageUrl, null);
  });

  /// test 3 - check correct answer index
  test('correctIndex should match correct option', () {

    // arrange
    final question = QuizQuestion(
      question: "Largest planet?",
      options: ["Earth", "Jupiter", "Mars"],
      correctIndex: 1,
    );

    // act
    final correctAnswer = question.options[question.correctIndex];

    // assert
    expect(correctAnswer, "Jupiter");
  });

  /// test 4 - checking options list should not empty
  test('options list should contain at least one item', () {

    // Arrange
    final question = QuizQuestion(
      question: "Sample question",
      options: ["Only option"],
      correctIndex: 0,
    );

    // Assert
    expect(question.options.isNotEmpty, true);
  });

}