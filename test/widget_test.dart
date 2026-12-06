
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

import 'package:planner_tugas_kuliah/main.dart';
import 'package:planner_tugas_kuliah/providers/tugas_provider.dart';

void main() {
  testWidgets('Planner Tugas Kuliah berhasil ditampilkan',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (_) => TugasProvider(),
        child: const PlannerApp(),
      ),
    );

    await tester.pumpAndSettle();

    expect(find.text('Planner Tugas Kuliah'), findsOneWidget);
    expect(find.text('Tambah Tugas'), findsOneWidget);
    expect(find.text('Daftar Tugas'), findsOneWidget);
  });
}
