import 'package:flutter_test/flutter_test.dart';
import 'package:krishi_doctor_ai/main.dart';

void main() {
  testWidgets('KrishiDoctorApp loads Home Dashboard correctly', (WidgetTester tester) async {
    await tester.pumpWidget(const KrishiDoctorApp());
    await tester.pumpAndSettle();

    // Verify Title and elements
    expect(find.textContaining('কৃষি ডাক্তার এআই'), findsWidgets);
    expect(find.text('প্রধান সেবাসমূহ'), findsOneWidget);
    expect(find.text('সার পরিমাপক'), findsOneWidget);
    expect(find.text('কৃষি বন্ধু এআই'), findsOneWidget);
  });
}
