import 'package:flutter_test/flutter_test.dart';
import 'package:globeex_android/main.dart';

void main() {
  testWidgets('GlobeexApp exibe abertura e avanca para boas-vindas',
      (WidgetTester tester) async {
    await tester.pumpWidget(const GlobeexApp());

    expect(find.text('GLOBEEX'), findsOneWidget);
    expect(find.text('CONECTANDO O MUNDO COM VOCÊ'), findsOneWidget);

    await tester.tap(find.text('Pular'));
    await tester.pumpAndSettle();

    expect(find.text('Bem-vindo(a)!'), findsOneWidget);
  });
}
