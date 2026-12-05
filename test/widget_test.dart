import 'package:flutter_test/flutter_test.dart';
import 'package:woman_app/main.dart';

void main() {
  testWidgets('WOMAN opens with a clearly labeled demonstration SOS', (tester) async {
    await tester.pumpWidget(const WomanApp());
    await tester.pumpAndSettle();

    expect(find.text('WOMAN'), findsOneWidget);
    expect(find.text('SOS'), findsOneWidget);
    expect(find.text('DEMONSTRAÇÃO'), findsOneWidget);
  });
}
