import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:news/utils/text_widget.dart';

void main() {
  group('TextWidget Widget Tests', () {
    testWidgets('should render the provided text', (WidgetTester tester) async {
      // Arrange
      const String text = 'Hello, TextWidget!';

      // Act
      await tester.pumpWidget(
        const MaterialApp(
          home: TextWidget(text: text),
        ),
      );

      // Assert
      expect(find.text(text), findsOneWidget);
    });

    testWidgets('should use default values when no properties are provided',
            (WidgetTester tester) async {
          // Arrange
          const String text = 'Default Text';

          // Act
          await tester.pumpWidget(
            const MaterialApp(
              home: TextWidget(text: text),
            ),
          );

          // Assert

          final Text widget = tester.widget<Text>(find.text(text));
          expect(widget.style?.fontSize, 16.0); // Default font size
          expect(widget.style?.fontWeight, FontWeight.normal); // Default weight
          expect(widget.textAlign, TextAlign.start); // Default alignment
        });

    testWidgets('should apply the provided font size',
            (WidgetTester tester) async {
          // Arrange
          const String text = 'Custom Font Size';
          const double fontSize = 20.0;

          // Act
          await tester.pumpWidget(
            const MaterialApp(
              home: TextWidget(text: text, fontSize: fontSize),
            ),
          );

          // Assert
          final Text widget = tester.widget<Text>(find.text(text));
          expect(widget.style?.fontSize, fontSize);
        });

    testWidgets('should apply the provided text color',
            (WidgetTester tester) async {
          // Arrange
          const String text = 'Custom Color';
          const Color color = Colors.red;

          // Act
          await tester.pumpWidget(
            const MaterialApp(
              home: TextWidget(text: text, color: color),
            ),
          );

          // Assert
          final Text widget = tester.widget<Text>(find.text(text));
          expect(widget.style?.color, color);
        });

    testWidgets('should apply the provided font weight',
            (WidgetTester tester) async {
          // Arrange
          const String text = 'Custom Font Weight';
          const FontWeight fontWeight = FontWeight.bold;

          // Act
          await tester.pumpWidget(
            const MaterialApp(
              home: TextWidget(text: text, fontWeight: fontWeight),
            ),
          );

          // Assert
          final Text widget = tester.widget<Text>(find.text(text));
          expect(widget.style?.fontWeight, fontWeight);
        });


  });
}

