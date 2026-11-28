import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:toneforge/contract/audio_settings.dart';
import 'package:toneforge/contract/core_message.dart';
import 'package:toneforge/features/settings/widgets/rate_mismatch.dart';
import 'package:toneforge/l10n/app_localizations.dart';

Future<void> _pump(WidgetTester t, String locale) async {
  const AudioRateMismatch mm = AudioRateMismatch(
    deviceRate: 44100,
    workingRate: 48000,
    message: CoreMessage(
      code: 'audio-rate-mismatch',
      message: 'MSG-ES',
      args: <String, Object?>{'deviceHz': 44100, 'workingHz': 48000},
    ),
    hint: CoreMessage(code: 'audio-rate-mismatch-hint', message: 'HINT-ES'),
    canUseDeviceRate: true,
    useLabel: CoreMessage(code: 'audio-rate-use-device', message: 'USE-ES', args: <String, Object?>{'hz': 44100}),
  );
  await t.pumpWidget(WidgetsApp(
    color: const Color(0xFF000000),
    locale: Locale(locale),
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    pageRouteBuilder: <T>(RouteSettings s, WidgetBuilder b) =>
        PageRouteBuilder<T>(settings: s, pageBuilder: (c, a, b2) => b(c)),
    home: DefaultTextStyle(
      style: const TextStyle(),
      child: RateMismatchNotice(mismatch: mm, onUseDeviceRate: () {}),
    ),
  ));
  await t.pump();
}

void main() {
  testWidgets('aviso de frecuencia traducido por código (en), sin el message del núcleo', (t) async {
    await _pump(t, 'en');
    final AppLocalizations l = lookupAppLocalizations(const Locale('en'));
    expect(find.text('MSG-ES'), findsNothing);
    expect(find.text('USE-ES'), findsNothing);
    expect(find.textContaining('44.1'), findsWidgets);
    expect(find.text(l.settings_audio_rateMismatchHint), findsOneWidget);
  });

  testWidgets('aviso de frecuencia en es compone con coma decimal', (t) async {
    await _pump(t, 'es');
    expect(find.text('MSG-ES'), findsNothing);
    expect(find.textContaining('44,1'), findsWidgets);
  });
}
