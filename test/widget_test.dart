import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:next_prayer/main.dart';

void main() {
  testWidgets('09:00 in Jakarta: Dhuhr is next', (tester) async {
    // 02:00 UTC is 09:00 in Jakarta.
    await tester.pumpWidget(
      NextPrayerApp(clock: () => DateTime.utc(2026, 12, 18, 2)),
    );
    expect(find.text('Dhuhr'), findsWidgets);
    expect(
      tester.widget<Text>(find.byKey(const Key('next-name'))).data,
      'Dhuhr',
    );
  });

  testWidgets('after Isha the countdown rolls into tomorrow\'s Fajr', (
    tester,
  ) async {
    // 16:00 UTC is 23:00 in Jakarta.
    await tester.pumpWidget(
      NextPrayerApp(clock: () => DateTime.utc(2026, 12, 18, 16)),
    );
    expect(
      tester.widget<Text>(find.byKey(const Key('next-name'))).data,
      'Fajr',
    );
    final cd = tester.widget<Text>(find.byKey(const Key('countdown'))).data!;
    expect(cd, matches(RegExp(r'^0[4-6]:\d{2}:\d{2}$')));
  });
}
