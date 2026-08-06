import 'package:flutter_test/flutter_test.dart';
import 'package:jobfusion/app.dart';

void main() {
  testWidgets('JobFusion app builds', (WidgetTester tester) async {
    await tester.pumpWidget(const JobFusionApp());
    await tester.pump();
    expect(find.byType(JobFusionApp), findsOneWidget);
  });
}
