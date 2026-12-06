import 'package:flutter_test/flutter_test.dart';
import 'package:noor_e_hidayat/main.dart';

void main() {
  testWidgets('shows Noor-e-Hidayat home screen', (tester) async {
    await tester.pumpWidget(const NoorApp());
    expect(find.textContaining('Noor-e-Hidayat'), findsWidgets);
  });
}
