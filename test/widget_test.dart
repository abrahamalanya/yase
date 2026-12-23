import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:yase/main.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('La aplicación Ya sé inicia correctamente', (tester) async {
    await tester.pumpWidget(const YaseApp());
    await tester.pumpAndSettle();

    expect(find.text('Una idea al día'), findsOneWidget);
    expect(find.text('Comenzar'), findsOneWidget);
  });
}
