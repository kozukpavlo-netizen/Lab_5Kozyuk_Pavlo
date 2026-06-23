import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_application_3/main.dart'; 
void main() {
  testWidgets('Перевірка автоматичного збільшення таймера кожну секунду', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    expect(find.text('0'), findsOneWidget);
    await tester.pump(const Duration(seconds: 1));
    expect(find.text('1'), findsOneWidget);
    await tester.pump(const Duration(seconds: 2));
    expect(find.text('3'), findsOneWidget);});}