import 'package:flutter_test/flutter_test.dart';
import 'package:pocket_kharcha/main.dart';
import 'package:pocket_kharcha/services/storage_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('PocketKharcha app loads home screen', (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues({});
    final appState = AppState();
    await appState.init();

    await tester.pumpWidget(PocketKharchaApp(appState: appState));
    await tester.pumpAndSettle();

    expect(find.text('PocketKharcha'), findsOneWidget);
    expect(find.text('Add Entry'), findsOneWidget);
  });
}
