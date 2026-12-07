import 'package:flutter_test/flutter_test.dart';
import 'package:movie_app/main.dart';

void main() {
  testWidgets('Movies app smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const MoviesApp());

    expect(find.byType(MoviesApp), findsOneWidget);
  });
}