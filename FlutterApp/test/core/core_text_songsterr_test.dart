import 'package:flutter_test/flutter_test.dart';
import 'package:toneforge/core/core_text.dart';
import 'package:toneforge/l10n/app_localizations.dart';
import 'package:toneforge/l10n/app_localizations_en.dart';
import 'package:toneforge/l10n/app_localizations_es.dart';

void main() {
  final AppLocalizations es = AppLocalizationsEs();
  final AppLocalizations en = AppLocalizationsEn();

  final cases = <(String, Map<String, Object?>, String Function(AppLocalizations))>[
    ('songsterr-issue-no-results', {}, (l) => l.tab_issueNoResults),
    ('songsterr-issue-rate-limited', {}, (l) => l.tab_issueRateLimited),
    ('songsterr-issue-offline', {}, (l) => l.tab_issueOffline),
    ('songsterr-issue-format-changed', {}, (l) => l.tab_issueFormatChanged),
    ('songsterr-issue-invalid-link', {}, (l) => l.tab_issueInvalidLink),
    ('songsterr-issue-http', {'status': 503}, (l) => l.tab_issueHttp(503)),
    ('songsterr-issue-nothing-to-align', {}, (l) => l.error_songsterrNothingToAlign),
    ('songsterr-issue-no-beat-grid', {}, (l) => l.error_songsterrNoBeatGrid),
    ('songsterr-load-unsupported', {}, (l) => l.error_songsterrLoadUnsupported),
    ('songsterr-load-offline', {}, (l) => l.error_songsterrLoadOffline),
    ('songsterr-load-timeout', {}, (l) => l.error_songsterrLoadTimeout),
    ('songsterr-load-cancelled', {}, (l) => l.error_songsterrLoadCancelled),
    ('songsterr-load-http', {'status': 404}, (l) => l.error_songsterrLoadHttp(404)),
    ('songsterr-issue-other', {'detail': 'd'}, (l) => l.error_tabDetail('d')),
    ('songsterr-suggest-automatic', {}, (l) => l.tab_sheetSuggestAuto),
    ('songsterr-reading', {}, (l) => l.tab_sheetWorkingRead),
    ('songsterr-downloading', {}, (l) => l.tab_sheetWorkingDownload),
    ('songsterr-aligning', {}, (l) => l.error_songsterrAligning),
    ('songsterr-working', {'detail': 'x'}, (l) => l.error_tabDetail('x')),
    ('songsterr-pairing-intro', {}, (l) => l.tab_sheetPairingHelp),
    ('songsterr-percent', {'n': 80}, (l) => l.error_songsterrPercent(80)),
    ('songsterr-unmeasured', {}, (l) => l.tab_sheetConfidenceUnmeasured),
    ('songsterr-extra-tracks', {'extra': 'Rítmica'}, (l) => l.tab_sheetExtraTracks('Rítmica')),
    ('songsterr-grid-save-failed', {'detail': 'd'}, (l) => l.error_songsterrGridSaveFailed('d')),
  ];

  for (final (code, args, expected) in cases) {
    test('$code (${args.keys.join(',')}) se traduce en es y en', () {
      expect(coreText(es, code, message: 'm', args: args), expected(es));
      expect(coreText(en, code, message: 'm', args: args), expected(en));
    });
  }

  test('falta un dato: cae a message', () {
    expect(coreText(es, 'songsterr-issue-http', message: 'Error N'), 'Error N');
    expect(coreText(es, 'songsterr-percent', message: '80 %'), '80 %');
  });

  test('el español coincide con el message del núcleo', () {
    expect(coreText(es, 'songsterr-percent', args: {'n': 80}), '80 %');
    expect(coreText(es, 'songsterr-unmeasured'), 'sin medir');
    expect(coreText(es, 'songsterr-aligning'), 'Alineando con el audio…');
  });
}
