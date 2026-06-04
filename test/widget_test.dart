// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';

import 'package:tubesngawi/main.dart';

void main() {
  testWidgets('GakuApp smoke test - verifies RoleSelectionPage is displayed', (WidgetTester tester) async {
    // Build GakuApp and trigger a frame.
    await tester.pumpWidget(const GakuApp());

    // Verify that the title "Pilih Akses Masuk" is shown.
    expect(find.text('Pilih Akses Masuk'), findsOneWidget);
    expect(find.text('GakumonHub'), findsOneWidget);

    // Verify that the role buttons exist.
    expect(find.text('Masuk Aplikasi Siswa'), findsOneWidget);
    expect(find.text('Masuk Halaman Admin'), findsOneWidget);
  });
}
