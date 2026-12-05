import 'package:flutter_test/flutter_test.dart';

import 'package:capstone/core/di/app_scope.dart';
import 'package:capstone/main.dart';

void main() {
  testWidgets('App smoke test shows Ruang Cerita login screen when unauthenticated',
      (WidgetTester tester) async {
    final dependencies = AppDependencies();

    await tester.pumpWidget(MetroCapstoneApp(dependencies: dependencies));

    expect(find.text('Ruang Cerita'), findsOneWidget);
    expect(find.text('Masuk ke Ruang Cerita'), findsOneWidget);

    dependencies.dispose();
  });
}
