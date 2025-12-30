import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:bioapp/app.dart';

void main() {
  testWidgets('Auth splash screen test', (WidgetTester tester) async {
    await tester.pumpWidget(const BioDocsApp());
    expect(find.byType(CircularProgressIndicator), findsWidgets);
  });
}
