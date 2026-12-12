import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:daynest/main.dart';

void main() {
  testWidgets('onboarding opens the daily planner', (tester) async {
    tester.view.physicalSize = const Size(375, 812);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const DaynestApp());

    expect(find.text('daynest'), findsOneWidget);
    await tester.tap(find.text('Start my day'));
    await tester.pumpAndSettle();

    expect(find.text("Today's tasks"), findsOneWidget);
    expect(find.text('Water the little plants'), findsOneWidget);
  });

  testWidgets('tasks can be completed and added to the selected day', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(375, 812);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const DaynestApp());
    await tester.tap(find.text('Start my day'));
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const ValueKey('task-checkbox-read-book')));
    await tester.pumpAndSettle();
    expect(find.text('2 of 4 done'), findsOneWidget);

    await tester.tap(find.text('Add a little task'));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.byType(TextField),
      'Pick up fresh flowers',
    );
    await tester.tap(find.text('Add to my day'));
    await tester.pumpAndSettle();

    expect(find.text('Pick up fresh flowers'), findsOneWidget);
    expect(find.text('2 of 5 done'), findsOneWidget);
  });

  testWidgets('calendar switches between month and week views', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(375, 812);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const DaynestApp());
    await tester.tap(find.text('Start my day'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Calendar').last);
    await tester.pumpAndSettle();

    expect(find.text('Your little plans'), findsOneWidget);
    expect(find.text('Month'), findsOneWidget);
    await tester.tap(find.text('Week'));
    await tester.pumpAndSettle();

    expect(find.text('Your little plans'), findsOneWidget);
    expect(find.text('Add to this day'), findsOneWidget);
  });
}
