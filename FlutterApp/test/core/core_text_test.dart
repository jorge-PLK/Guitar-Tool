import 'package:flutter_test/flutter_test.dart';
import 'package:toneforge/contract/core_message.dart';
import 'package:toneforge/core/core_client.dart';
import 'package:toneforge/core/core_text.dart';
import 'package:toneforge/l10n/app_localizations.dart';
import 'package:toneforge/l10n/app_localizations_en.dart';
import 'package:toneforge/l10n/app_localizations_es.dart';

void main() {
  final AppLocalizations es = AppLocalizationsEs();
  final AppLocalizations en = AppLocalizationsEn();

  // código, args, texto esperado en es y en.
  final cases = <(String, Map<String, Object?>, String Function(AppLocalizations))>[
    ('spotify-rejected', {'status': 401}, (l) => l.library_spotifyRejected),
    ('spotify-rate-limited', {'retryAfter': 30}, (l) => l.library_spotifyRateLimited(30)),
    ('import-notice-m4a-fallback', {}, (l) => l.error_importNoticeM4aFallback),
    ('separation-failed', {'detail': 'd'}, (l) => l.error_separationFailed('d')),
    ('analysis-failed', {'detail': 'd'}, (l) => l.error_analysisFailed('d')),
    ('guitar-split-failed', {'detail': 'd'}, (l) => l.error_guitarSplitFailed('d')),
    ('video-conversion-failed', {'detail': 'd'}, (l) => l.error_videoConversionFailed('d')),
    ('playlist-separate-failed', {'title': 'Luna', 'detail': 'd'}, (l) => l.error_playlistSeparateFailed('Luna', 'd')),
    ('import-unsupported-format', {'name': 'a.ogg'}, (l) => l.error_importUnsupportedFormat('a.ogg')),
    ('import-file-not-found', {'path': '/x.mp3'}, (l) => l.error_importFileNotFound('/x.mp3')),
    ('take-not-found', {'takeId': 't1'}, (l) => l.error_takeNotFound('t1')),
    ('take-audio-missing', {'takeId': 't1'}, (l) => l.error_takeAudioMissing),
    ('delete-failed', {'detail': 'd'}, (l) => l.error_deleteFailed('d')),
    ('trash-failed', {'detail': 'd'}, (l) => l.error_trashFailed('d')),
    ('internal', {'detail': 'd'}, (l) => l.error_internal('d')),
    ('relocate-in-progress', {}, (l) => l.error_relocateInProgress),
    ('project-folder-missing', {'path': '/p'}, (l) => l.error_projectFolderMissing),
    ('library-reveal-failed', {'detail': 'd'}, (l) => l.error_libraryRevealFailed('d')),
    ('reveal-file-failed', {'detail': 'd'}, (l) => l.error_revealFileFailed('d')),
    ('no-projects-folder', {}, (l) => l.error_noProjectsFolder),
    ('no-projects-folder', {'path': '/p'}, (l) => l.error_projectsFolderMissing('/p')),
    ('projects-folder-save-failed', {'detail': 'd'}, (l) => l.error_projectsFolderSaveFailed('d')),
    ('playlist-item-not-found', {'id': 'i1'}, (l) => l.error_playlistItemNotFound('i1')),
    ('playlist-candidate-not-found', {'id': 'c1'}, (l) => l.error_playlistCandidateNotFound),
  ];

  group('coreText por código', () {
    for (final (code, args, expected) in cases) {
      test('$code ${args.keys.join(",")}', () {
        expect(coreText(es, code, message: 'crudo', args: args), expected(es));
        expect(coreText(en, code, message: 'crudo', args: args), expected(en));
        expect(expected(es), isNot('crudo'));
      });
    }

    test('textos concretos en es y en', () {
      expect(coreText(es, 'separation-failed', args: {'detail': 'modelo roto'}), contains('modelo roto'));
      expect(coreText(en, 'separation-failed', args: {'detail': 'broken'}), contains('broken'));
      expect(coreText(es, 'spotify-rate-limited', args: {'retryAfter': 30}), 'Spotify pide esperar 30 s');
      expect(coreText(en, 'spotify-rate-limited', args: {'retryAfter': 30}), 'Spotify asks to wait 30 s');
      expect(coreText(es, 'playlist-separate-failed', args: {'title': 'Luna', 'detail': 'x'}),
          'No se pudo separar Luna: x');
      expect(coreText(en, 'import-file-not-found', args: {'path': '/x'}), isNot(contains('existe')));
    });
  });

  group('coreText: respaldos', () {
    test('código desconocido cae a message', () {
      expect(coreText(es, 'nuevo-codigo', message: 'Texto del núcleo'), 'Texto del núcleo');
    });

    test('falta un arg: cae a message', () {
      expect(coreText(es, 'separation-failed', message: 'respaldo'), 'respaldo');
      expect(coreText(es, 'separation-failed', message: 'respaldo', args: {'detail': ''}), 'respaldo');
      expect(coreText(es, 'playlist-separate-failed', message: 'respaldo', args: {'title': 'Luna'}), 'respaldo');
      expect(coreText(es, 'spotify-rate-limited', message: 'respaldo', args: {'retryAfter': 'x'}), 'respaldo');
    });

    test('message vacío o nulo cae a error_unknown', () {
      expect(coreText(es, 'nuevo-codigo'), es.error_unknown);
      expect(coreText(es, 'nuevo-codigo', message: '  '), es.error_unknown);
      expect(coreText(en, 'separation-failed', message: ''), en.error_unknown);
    });

    test('códigos de contexto existentes', () {
      expect(coreText(es, 'busy'), es.library_errBusy);
      expect(coreText(es, 'not-found'), es.library_errProjectNotFound);
      expect(coreText(es, 'duplicate'), es.library_errDuplicate);
    });
  });

  group('atajos', () {
    test('coreErrorText usa code, message y args', () {
      expect(coreErrorText(es, const CoreError('trash-failed', 'x', {'detail': 'd'})), es.error_trashFailed('d'));
      expect(coreErrorText(es, const CoreError('raro', 'x')), 'x');
    });

    test('coreMessageText usa code, message y args', () {
      const m = CoreMessage(code: 'take-not-found', message: 'x', args: {'takeId': 't'});
      expect(coreMessageText(en, m), en.error_takeNotFound('t'));
      expect(coreMessageText(en, const CoreMessage(code: 'raro', message: 'm')), 'm');
    });
  });
}
