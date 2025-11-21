// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';

import 'package:letter_trivia/data/trivia_data.dart';
import 'package:letter_trivia/main.dart';

void main() {
  testWidgets('Letter trivia difficulty buttons render', (tester) async {
    final mockData = TriviaData.fromJson({
      'countriesByLetter': const {},
      'placesByLetter': const {},
      'thingsByLetter': const {},
      'namesByLetter': const {},
      'fruitsByLetter': const {},
      'capitalsByLetter': const {},
      'organsByLetter': const {},
      'scienceTermsByLetter': const {},
      'historicalFiguresByLetter': const {},
      'geniusRiddles': const [],
    });

    await tester.pumpWidget(LetterTriviaApp(triviaData: mockData));

    expect(find.text('Easy'), findsOneWidget);
    expect(find.text('Medium'), findsOneWidget);
    expect(find.text('Hard'), findsOneWidget);
  });
}
