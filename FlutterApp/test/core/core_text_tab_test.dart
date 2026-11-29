import 'package:flutter_test/flutter_test.dart';
import 'package:toneforge/contract/core_message.dart';
import 'package:toneforge/contract/tab.dart';
import 'package:toneforge/core/core_text.dart';
import 'package:toneforge/l10n/app_localizations.dart';
import 'package:toneforge/l10n/app_localizations_en.dart';
import 'package:toneforge/l10n/app_localizations_es.dart';

void main() {
  final AppLocalizations es = AppLocalizationsEs();
  final AppLocalizations en = AppLocalizationsEn();

  final cases = <(String, Map<String, Object?>, String Function(AppLocalizations))>[
    ('tab-missing-track', {}, (l) => l.error_tabMissingTrack),
    ('tab-unknown-track', {'track': 'bass'}, (l) => l.error_tabUnknownTrack('bass')),
    ('tab-bad-source', {}, (l) => l.error_tabBadSource),
    ('tab-no-library', {}, (l) => l.error_tabNoLibrary),
    ('tab-source-save-failed', {'detail': 'd'}, (l) => l.error_tabSourceSaveFailed('d')),
    ('tab-no-score', {}, (l) => l.error_tabNoScore),
    ('tab-not-ready-transcribe', {}, (l) => l.error_tabNotReadyTranscribe),
    ('tab-track-not-transcribable', {'track': 'x'}, (l) => l.error_tabTrackNotTranscribable('x')),
    ('tab-unknown-span-action', {'action': 'a'}, (l) => l.error_tabUnknownSpanAction('a')),
    ('tab-position-not-in-score', {}, (l) => l.error_tabPositionNotInScore),
    ('tab-not-ready', {}, (l) => l.error_tabNotReady),
    ('tab-value-not-digit', {}, (l) => l.error_tabValueNotDigit),
    ('tab-unknown-drum-piece', {'piece': 'p'}, (l) => l.error_tabUnknownDrumPiece('p')),
    ('tab-unknown-ornament', {'name': 'o'}, (l) => l.error_tabUnknownOrnament('o')),
    ('tab-missing-track-preset', {}, (l) => l.error_tabMissingTrackPreset),
    ('tab-unknown-edit-op', {'op': 'nope'}, (l) => l.error_tabUnknownEditOp('nope')),
    ('tab-no-score-to-export', {}, (l) => l.error_tabNoScoreToExport),
    ('tab-bad-base64', {}, (l) => l.error_tabBadBase64),
    ('tab-export-save-failed', {'file': 'a.gp', 'detail': 'd'}, (l) => l.error_tabExportSaveFailed('a.gp', 'd')),
    ('tab-notice-redone', {'redone': 'bass'}, (l) => l.error_tabNoticeRedone('bass')),
    ('tab-notice-transcription', {'shifted': 2, 'dropped': 1}, (l) => l.error_tabNoticeTranscriptionBoth('2', '1')),
    ('tab-notice-transcription', {'shifted': 2}, (l) => l.error_tabNoticeTranscriptionShifted('2')),
    ('tab-notice-transcription', {'dropped': 1}, (l) => l.error_tabNoticeTranscriptionDropped('1')),
    ('songsterr-warning', {'detail': 'w'}, (l) => l.error_tabDetail('w')),
    ('tab-open-failed', {'detail': 'd'}, (l) => l.error_tabDetail('d')),
    ('tab-transcribe-failed', {'detail': 'd'}, (l) => l.error_tabDetail('d')),
    ('tab-score-build-failed', {'detail': 'd'}, (l) => l.error_tabDetail('d')),
    ('tab-edit-failed', {'detail': 'd'}, (l) => l.error_tabDetail('d')),
    ('tab-synth-failed', {'detail': 'd'}, (l) => l.error_tabDetail('d')),
    ('tab-soundfont-missing', {'path': 'sf/x.sf2'}, (l) => l.error_tabSoundfontMissing('sf/x.sf2')),
    ('tab-flash-no-hits', {}, (l) => l.error_tabFlashNoHits),
    ('tab-flash-no-notes', {}, (l) => l.error_tabFlashNoNotes),
    ('tab-flash-tuning-report', {'shifted': 3, 'dropped': 1}, (l) => l.error_tabFlashTuningReport('3', '1')),
    ('tab-flash-save-failed', {'detail': 'd'}, (l) => l.error_tabFlashSaveFailed('d')),
    ('tab-flash-synth-failed', {'detail': 'd', 'reason': 'r'}, (l) => l.error_tabFlashSynthFailed('d')),
    ('tab-flash-exported', {'file': 'a.gp'}, (l) => l.error_tabFlashExported('a.gp')),
    ('tab-edit-nothing-selected', {}, (l) => l.error_tabEditNothingSelected),
    ('tab-edit-wrong-track-kind', {}, (l) => l.error_tabEditWrongTrackKind),
    ('tab-edit-no-string', {}, (l) => l.error_tabEditNoString),
    ('tab-edit-fret-range', {}, (l) => l.error_tabEditFretRange),
    ('tab-edit-string-occupied', {}, (l) => l.error_tabEditStringOccupied),
    ('tab-edit-invalid-position', {}, (l) => l.error_tabEditInvalidPosition),
    ('tab-edit-invalid-duration', {}, (l) => l.error_tabEditInvalidDuration),
    ('tab-edit-no-tie-origin', {}, (l) => l.error_tabEditNoTieOrigin),
  ];

  for (final (code, args, expected) in cases) {
    test('$code (${args.keys.join(',')}) se traduce en es y en', () {
      expect(coreText(es, code, message: 'm', args: args), expected(es));
      expect(coreText(en, code, message: 'm', args: args), expected(en));
    });
  }

  test('falta un dato: cae a message; tab-failed y desconocido también', () {
    expect(coreText(es, 'tab-unknown-track', message: 'Pista X'), 'Pista X');
    expect(coreText(es, 'tab-failed', message: 'Fallo'), 'Fallo');
  });

  test('el español coincide con el message del núcleo (fixture)', () {
    expect(coreText(es, 'tab-unknown-edit-op', args: {'op': 'nope'}), 'Operación de edición desconocida: nope.');
    expect(coreText(en, 'tab-unknown-edit-op', args: {'op': 'nope'}), 'Unknown edit operation: nope.');
  });

  test('error de pista y de progreso son CoreMessage', () {
    final p = TabProgressEvent.fromJson({
      'state': 'failed',
      'track': 'bass',
      'fraction': 0.4,
      'error': {'code': 'tab-transcribe-failed', 'message': 'x', 'args': {'detail': 'x'}},
    });
    expect(p.error, isA<CoreMessage>());
    expect(coreMessageText(en, p.error!), 'x');
  });
}
