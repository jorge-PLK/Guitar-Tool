import 'package:flutter_test/flutter_test.dart';
import 'package:toneforge/core/core_client.dart';
import 'package:toneforge/shell/shell_providers.dart';
import 'package:toneforge/shell/shell_route.dart';
import 'package:toneforge/theme/icons.dart';
import 'package:toneforge/widgets/tf_buttons.dart';
import 'package:toneforge/widgets/tf_progress.dart';

import 'screen_support.dart';

void analysis(Json o, String state, {String? error}) {
  final a = (o['analysis']! as Map).cast<String, Object?>();
  a['state'] = state;
  if (error != null) {
    a['error'] = {
      'code': 'analysis-failed',
      'message': error,
      'args': {'detail': error},
    };
  }
}

void main() {
  group('banner de análisis', () {
    testWidgets('ready no pinta nada', (tester) async {
      await pumpBacking(tester);
      expect(find.text(es.backing_analyzing), findsNothing);
      expect(find.text(es.backing_analysisMissing), findsNothing);
      expect(find.text(es.backing_analyze), findsNothing);
      expect(find.byType(TfSpinner), findsNothing);
    });

    testWidgets('analyzing: spinner y texto', (tester) async {
      await pumpBacking(tester, tweak: (o) => analysis(o, 'analyzing'));
      expect(find.text(es.backing_analyzing), findsOneWidget);
      expect(find.byType(TfSpinner), findsOneWidget);
      expect(find.text(es.backing_analyze), findsNothing);
    });

    testWidgets('missing: «Analizar» llama a study.analyze', (tester) async {
      final rig = await pumpBacking(tester, tweak: (o) => analysis(o, 'missing'));
      expect(find.text(es.backing_analysisMissing), findsOneWidget);
      await tester.tap(find.text(es.backing_analyze));
      await settleFrames(tester);
      expect(rig.methods, contains('study.analyze'));
    });

    testWidgets('failed: mensaje y «Reintentar» llama a study.analyze', (tester) async {
      final rig = await pumpBacking(tester, tweak: (o) => analysis(o, 'failed', error: 'sin memoria'));
      expect(find.text(es.backing_analysisFailed('sin memoria')), findsOneWidget);
      await tester.tap(find.text(es.backing_retry));
      await settleFrames(tester);
      expect(rig.methods, contains('study.analyze'));
    });

    testWidgets('error de carga en una caja propia', (tester) async {
      await pumpBacking(tester, tweak: (o) => o['loadError'] = {
            'code': 'load-stems-failed',
            'message': 'No se pudieron cargar los stems (Stem ilegible).',
            'args': {'detail': 'Stem ilegible'},
          });
      expect(find.text(es.error_loadStemsFailed('Stem ilegible')), findsOneWidget);
    });
  });

  group('cabecera', () {
    testWidgets('artista · título y «Backing track»', (tester) async {
      await pumpBacking(tester);
      expect(find.text(es.backing_title), findsOneWidget);
      expect(find.textContaining('Banda · '), findsOneWidget);
    });

    testWidgets('sin artista solo el título', (tester) async {
      await pumpBacking(tester, tweak: (o) {
        o['artist'] = null;
        o['title'] = 'Solo título';
      });
      expect(find.text('Solo título'), findsOneWidget);
    });

    testWidgets('«Sin guitarras» aparece con guitarra y llama a study.setMix', (tester) async {
      final rig = await pumpBacking(tester);
      expect(find.text(es.backing_withoutGuitars), findsOneWidget);
      await tester.tap(find.text(es.backing_withoutGuitars));
      await settleFrames(tester);
      expect(rig.methods.where((m) => m == 'study.setMix'), isNotEmpty);
    });

    testWidgets('sin guitarra no hay píldora', (tester) async {
      await pumpBacking(tester, tweak: (o) {
        final t = (o['transport']! as Map).cast<String, Object?>();
        t['channels'] = [
          for (final c in (t['channels']! as List).cast<Map<String, dynamic>>())
            if (c['kind'] != 'guitar') c,
        ];
      });
      expect(find.text(es.backing_withoutGuitars), findsNothing);
      expect(find.text(es.backing_tabButton), findsOneWidget);
    });

    testWidgets('«Tablatura» lleva el icono de notas delante del texto', (tester) async {
      await pumpBacking(tester);
      final Finder button = find.ancestor(
        of: find.text(es.backing_tabButton),
        matching: find.byType(TfSecondaryButton),
      );
      expect(button, findsOneWidget);
      expect(
        find.descendant(of: button, matching: find.byType(TfIconView)),
        findsOneWidget,
      );
      final TfIconView icon = tester.widget(
        find.descendant(of: button, matching: find.byType(TfIconView)),
      );
      expect(icon.icon, TfIcon.musicQuarternote3);
    });

    testWidgets('«Tablatura» navega a la pestaña', (tester) async {
      final rig = await pumpBacking(tester);
      rig.container.read(shellRouteProvider.notifier).select(ShellRoute.backing);
      await tester.tap(find.text(es.backing_tabButton));
      await settleFrames(tester);
      expect(rig.container.read(shellRouteProvider), ShellRoute.tab);
    });
  });
}
