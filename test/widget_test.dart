import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:rashd1/main.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('Rashd opens the Arabic login screen for a new session', (tester) async {
    final preferences = await SharedPreferences.getInstance();

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          sharedPreferencesProvider.overrideWithValue(preferences),
        ],
        child: const RashdApp(),
      ),
    );

    await tester.pump();
    expect(find.text('مرحباً بك في رَشْد'), findsOneWidget);
    expect(find.text('تسجيل الدخول'), findsOneWidget);
  });
}
