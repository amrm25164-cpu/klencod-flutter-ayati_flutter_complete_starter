import 'package:flutter_test/flutter_test.dart';
import 'package:ayati/main.dart';

void main() {
  testWidgets('Ayati home screen loads', (tester) async {
    await tester.pumpWidget(const AyatiApp());
    expect(find.text('آياتي'), findsOneWidget);
    expect(find.text('اصنع فيديو قرآنيًا'), findsOneWidget);
  });
}
