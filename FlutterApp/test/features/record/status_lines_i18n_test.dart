import 'dart:convert';
import 'dart:io';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:toneforge/contract/record_state.dart';
import 'package:toneforge/features/record/record_store.dart';
import 'package:toneforge/features/record/widgets/status_lines.dart';
import 'package:toneforge/l10n/app_localizations.dart';

class _FixedStore extends RecordStore {
  _FixedStore(this.fixed);
  final RecordState fixed;

  @override
  RecordState build() => fixed;
}

Future<void> _pump(WidgetTester t, String locale) async {
  final Map<String, Object?> j =
      (json.decode(File('../Contract/fixtures/record/record.open.result.json').readAsStringSync()) as Map)
          .cast<String, Object?>();
  j['notices'] = <Object?>[
    <String, Object?>{'code': 'take-cut', 'message': 'La toma se detuvo y se guardó lo grabado.'},
    <String, Object?>{
      'code': 'take-save-failed',
      'message': 'x',
      'args': <String, Object?>{'detail': 'disk full'},
    },
  ];
  final RecordState s = RecordState(snapshot: RecordSnapshot.fromJson(j), opened: true);
  await t.pumpWidget(ProviderScope(
    overrides: [recordStoreProvider.overrideWith(() => _FixedStore(s))],
    child: WidgetsApp(
      color: const Color(0xFF000000),
      locale: Locale(locale),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      pageRouteBuilder: <T>(RouteSettings s, WidgetBuilder b) =>
          PageRouteBuilder<T>(settings: s, pageBuilder: (c, a, b2) => b(c)),
      home: const DefaultTextStyle(style: TextStyle(), child: RecordStatusLines()),
    ),
  ));
  await t.pump();
}

void main() {
  testWidgets('aviso take-cut traducido al inglés (no el message en español)', (t) async {
    await _pump(t, 'en');
    expect(find.text('The take was stopped and what was recorded was saved.'), findsOneWidget);
    expect(find.textContaining('se guardó'), findsNothing);
    expect(find.text('Could not save the take: disk full'), findsOneWidget);
  });

  testWidgets('aviso take-cut en español', (t) async {
    await _pump(t, 'es');
    expect(find.text('La toma se detuvo y se guardó lo grabado.'), findsOneWidget);
  });
}
