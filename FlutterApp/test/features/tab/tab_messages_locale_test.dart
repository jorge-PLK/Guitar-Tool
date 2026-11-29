import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:toneforge/contract/core_message.dart';
import 'package:toneforge/contract/tab.dart';
import 'package:toneforge/features/tab/tab_footer.dart';
import 'package:toneforge/features/tab/tab_phase_overlay.dart';
import 'package:toneforge/features/tab/tab_store.dart';
import 'package:toneforge/l10n/app_localizations.dart';
import 'package:toneforge/l10n/app_localizations_en.dart';
import 'package:toneforge/l10n/app_localizations_es.dart';
import 'package:toneforge/theme/tokens.dart';

import '../../support/harness.dart';
import 'tab_test_support.dart';

/// Store con estado fijo: aísla la traducción por código del resto de la pantalla.
class _FixedStore extends TabStore {
  _FixedStore(this._s);
  final TabStoreState _s;

  @override
  TabStoreState build() => _s;
}

Future<void> _pump(WidgetTester tester, Locale locale, TabStoreState s, Widget child) async {
  setTestSurface(tester, const Size(700, 300));
  await tester.pumpWidget(ProviderScope(
    overrides: [tabStoreProvider.overrideWith(() => _FixedStore(s))],
    child: WidgetsApp(
      color: TfColors.bg,
      debugShowCheckedModeBanner: false,
      locale: locale,
      supportedLocales: const [Locale('es'), Locale('en')],
      localizationsDelegates: const [
        AppLocalizations.delegate,
        DefaultWidgetsLocalizations.delegate,
      ],
      pageRouteBuilder: <T>(RouteSettings settings, WidgetBuilder builder) => PageRouteBuilder<T>(
        settings: settings,
        pageBuilder: (BuildContext c, Animation<double> a, Animation<double> b) => builder(c),
      ),
      home: DefaultTextStyle(style: const TextStyle(), child: child),
    ),
  ));
  await tester.pump();
}

void main() {
  setUpAll(() async {
    await findFixtures();
    await loadTfFonts();
  });

  const flash = CoreMessage(
    code: 'tab-flash-exported',
    message: 'Guardado a.gp',
    args: {'file': 'a.gp'},
  );
  TabState failed() => TabState.fromJson({
    ...fixture('tab.open.result.json'),
    'phase': 'failed',
    'error': {
      'code': 'tab-no-score',
      'message': 'Aún no hay partitura.',
    },
  });

  for (final (loc, flashText) in [('es', 'Guardado a.gp.'), ('en', 'Saved a.gp.')]) {
    testWidgets('flash del pie se traduce por código ($loc)', (tester) async {
      await _pump(tester, Locale(loc), const TabStoreState(flash: flash), const TabFooter());
      expect(find.text(flashText), findsOneWidget);
    });

    testWidgets('error de fase failed se traduce por código ($loc)', (tester) async {
      await _pump(tester, Locale(loc), TabStoreState(tab: failed()), const TabPhaseOverlay());
      expect(find.text(loc == 'es' ? AppLocalizationsEs().error_tabNoScore : AppLocalizationsEn().error_tabNoScore),
          findsOneWidget);
    });
  }

  testWidgets('flash desconocido cae al message', (tester) async {
    await _pump(
      tester,
      const Locale('en'),
      const TabStoreState(flash: CoreMessage(code: 'x-nuevo', message: 'Texto del núcleo')),
      const TabFooter(),
    );
    expect(find.text('Texto del núcleo'), findsOneWidget);
  });
}
