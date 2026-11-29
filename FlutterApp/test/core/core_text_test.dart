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
    ('playlist-indicator-loading', {}, (l) => l.library_plIndLoading),
    ('playlist-indicator-searching', {'current': 2, 'total': 5}, (l) => l.library_plIndSearching(2, 5)),
    ('playlist-indicator-running', {'current': 1, 'total': 2}, (l) => l.library_plIndImporting(1, 2)),
    ('playlist-indicator-stopped', {}, (l) => l.library_plIndStopped),
    ('playlist-indicator-finished', {}, (l) => l.library_plIndFinished),
    ('playlist-indicator-cancelled', {}, (l) => l.library_plIndCancelled),
    ('separation-audio-missing', {}, (l) => l.error_separationAudioMissing),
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

  group('coreText 5.5a-2', () {
    test('indicador de lista y audio ausente en español', () {
      expect(coreText(es, 'playlist-indicator-running', args: {'current': 1, 'total': 2}), 'Importando 1 de 2');
      expect(coreText(es, 'playlist-indicator-searching', args: {'current': 3, 'total': 9}), 'Buscando 3 de 9');
      expect(coreText(es, 'playlist-indicator-cancelled'), 'Importación cancelada');
      expect(coreText(en, 'playlist-indicator-loading'), 'Reading the playlist…');
    });

    test('falta current o total: cae a message', () {
      expect(coreText(es, 'playlist-indicator-running', message: 'respaldo', args: {'current': 1}), 'respaldo');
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

  group('coreText 5.5b', () {
    const d = {'detail': 'd'};
    final simple = <(String, Map<String, Object?>)>[
      ('calibration-row-latency', {'ms': 50.01, 'samples': 2400.5}),
      ('calibration-row-spread', {'ms': 0.0, 'samples': 0.0}),
      ('calibration-row-rig-delay', {'ms': 1.5}),
      ('calibration-row-rig-delay-none', {}),
      ('calibration-row-corrected-takes', {'count': 3}),
      ('calibration-failure-noSignal', {}),
      ('calibration-failure-saturated', {}),
      ('calibration-failure-unstable', {'spreadMS': 2.5}),
      ('calibration-hint-noSignal', {}),
      ('calibration-hint-saturated', {}),
      ('calibration-hint-unstable', {}),
      ('calibration-failed', d),
      ('calibration-save-failed', d),
      ('calibration-no-settings', {}),
      ('audio-rate-mismatch', {'deviceHz': 44100.0, 'workingHz': 48000.0}),
      ('audio-rate-mismatch-hint', {}),
      ('audio-rate-use-device', {'hz': 44100.0}),
      ('audio-block-busy', {}),
      ('audio-block-rate-mismatch', {'deviceHz': 44100, 'workingHz': 48000}),
      ('audio-block-session-unavailable', d),
      ('profile-save-failed', d),
      ('session-open-failed', d),
      ('session-interrupted', d),
      ('host-rate-mismatch', {'workingHz': 48000}),
      ('host-no-stems', {}),
      ('host-device-failed', d),
      ('take-save-failed', d),
      ('record-start-failed', d),
      ('take-cut', {}),
      ('take-interrupted', d),
      ('take-rig-delay-unreliable', {}),
      ('take-no-sink', {}),
      ('record-device-closed', {}),
      ('record-no-camera-frames', {}),
      ('record-failed', d),
      ('punch-take-not-found', {}),
      ('project-orphan-takes', {}),
      ('take-delete-failed', d),
      ('load-stems-failed', d),
      ('load-audio-output-failed', d),
      ('load-takes-failed', d),
      ('take-project-save-failed', d),
      ('take-project-save-unsupported', {}),
      ('record-camera-none', {}),
      ('record-camera-chosen-missing', {}),
      ('record-camera-disconnected', {}),
      ('record-camera-open-failed', d),
      ('preview-camera-none', {}),
      ('preview-camera-chosen-missing', {}),
      ('preview-camera-denied', {}),
      ('preview-camera-open-failed', d),
      ('camera-privacy-open-failed', d),
      ('project-read-failed', d),
      ('take-no-audio', {}),
      ('take-load-failed', d),
      ('video-failed', d),
      ('video-unreadable', d),
      ('video-ffmpeg-failed', d),
      ('video-verification-failed', d),
      ('model-failed', d),
    ];
    for (final (code, args) in simple) {
      test(code, () {
        for (final l in <AppLocalizations>[es, en]) {
          final t = coreText(l, code, message: 'crudo', args: args);
          expect(t, isNot('crudo'), reason: '$code ${l.localeName}');
          expect(t, isNotEmpty);
        }
        if (args.isNotEmpty) {
          expect(coreText(es, code, message: 'crudo', args: const {'zz': 1}), 'crudo');
        }
      });
    }

    test('números con la coma de la locale', () {
      expect(coreText(es, 'calibration-row-latency', args: {'ms': 50.01, 'samples': 2400.0}), contains('50,01'));
      expect(coreText(en, 'calibration-row-latency', args: {'ms': 50.01, 'samples': 2400.0}), contains('50.01'));
      expect(coreText(es, 'calibration-row-spread', args: {'ms': 0.0, 'samples': 0.0}), contains('0,000'));
    });

    test('audio-rate-mismatch y audio-block-rate-mismatch', () {
      final t = coreText(es, 'audio-rate-mismatch', args: {'deviceHz': 44100.0, 'workingHz': 48000.0});
      expect(t, contains('44,1 kHz'));
      expect(t, contains('48 kHz'));
      expect(coreText(es, 'audio-rate-use-device', args: {'hz': 44100.0}), contains('44,1 kHz'));
      expect(coreText(en, 'audio-rate-mismatch', args: {'deviceHz': 44100.0, 'workingHz': 48000.0}), contains('44.1 kHz'));
      expect(coreText(es, 'audio-block-rate-mismatch', args: {'deviceHz': 44100, 'workingHz': 48000}), contains('44,1'));
    });
  });

  group('coreText 5.5e: motivos de audio', () {
    test('interrupciones por reason, es y en', () {
      for (final code in ['session-interrupted', 'take-interrupted']) {
        String t(AppLocalizations l, Map<String, Object?> a) => coreText(l, code, message: 'crudo', args: a);
        expect(t(es, {'reason': 'device-disconnected', 'detail': 'd'}), contains('Se desconectó el dispositivo.'));
        expect(t(en, {'reason': 'device-disconnected', 'detail': 'd'}), contains('The device was disconnected.'));
        expect(t(es, {'reason': 'sample-rate-changed', 'rateHz': 44100, 'detail': 'd'}),
            contains('El dispositivo cambió a 44,1 kHz.'));
        expect(t(en, {'reason': 'sample-rate-changed', 'rateHz': 48000, 'detail': 'd'}),
            contains('The device switched to 48 kHz.'));
        expect(t(es, {'reason': 'otro', 'detail': 'respaldo'}), contains('respaldo'));
        expect(t(es, {'reason': 'otro'}), 'crudo');
      }
    });

    test('session-unavailable de audio por reason', () {
      String t(AppLocalizations l, Map<String, Object?> a) =>
          coreText(l, 'audio-block-session-unavailable', message: 'crudo', args: a);
      expect(t(es, {'reason': 'device-not-open', 'detail': 'd'}), 'El dispositivo no está abierto.');
      expect(t(en, {'reason': 'backing-not-playing', 'detail': 'd'}), 'The backing is not playing through the device.');
      expect(t(es, {'reason': 'host-no-stems', 'detail': 'd'}), es.error_hostNoStems);
      expect(t(es, {'reason': 'nuevo', 'detail': 'respaldo'}), 'respaldo');
      expect(t(es, {'reason': 'nuevo'}), 'crudo');
    });
  });

  group('coreText 5.5d', () {
    const withDetail = <String>[
      'montage-preview-failed', 'montage-preview-video-failed', 'montage-preview-compose-failed',
      'montage-audio-mix-failed', 'montage-audio-open-failed', 'audio-play-failed', 'audio-open-failed',
      'montage-export-failed', 'montage-frame-read-failed', 'montage-frame-save-failed',
    ];
    const plain = <String>[
      'montage-stage-mixing', 'montage-stage-encoding', 'montage-no-video-takes', 'montage-export-running',
      'montage-videos-converting', 'montage-framing-pending', 'montage-take-no-video', 'montage-take-no-frame',
    ];
    test('con detail: traduce en es y en, y cae a message sin detail', () {
      for (final c in withDetail) {
        final e = coreText(en, c, message: 'MSG', args: {'detail': 'D'});
        expect(e, contains('D'), reason: c);
        expect(e, isNot('MSG'), reason: c);
        expect(coreText(es, c, message: 'MSG', args: {'detail': 'D'}), isNot(e), reason: c);
        expect(coreText(en, c, message: 'MSG'), 'MSG', reason: c);
      }
    });
    test('sin args: traduce y no cae a message', () {
      for (final c in plain) {
        expect(coreText(en, c, message: 'MSG'), isNot('MSG'), reason: c);
        expect(coreText(es, c, message: 'MSG'), isNot('MSG'), reason: c);
      }
      expect(coreText(en, 'montage-stage-encoding'), 'Encoding the video');
    });
    test('framing-failed devuelve detail y audioMessageText prefiere args.code', () {
      expect(coreText(es, 'montage-framing-failed', args: {'detail': 'sin vídeo'}), 'sin vídeo');
    });
  });

  group('coreText 5.5c1', () {
    const withDetail = <String>[
      'study-sections-save-failed', 'study-save-failed', 'study-names-save-failed',
      'study-guitar-options-save-failed', 'separation-invalid-input',
    ];
    const plain = <String>[
      'backing-no-stems', 'guitar-lead-model-unavailable', 'separation-helper-missing', 'separation-not-finished',
    ];
    test('con detail: traduce y cae a message sin detail', () {
      for (final c in withDetail) {
        final e = coreText(en, c, message: 'MSG', args: {'detail': 'D'});
        expect(e, contains('D'), reason: c);
        expect(coreText(es, c, message: 'MSG', args: {'detail': 'D'}), isNot(e), reason: c);
        expect(coreText(en, c, message: 'MSG'), 'MSG', reason: c);
      }
    });
    test('sin args: traduce', () {
      for (final c in plain) {
        expect(coreText(en, c, message: 'MSG'), isNot('MSG'), reason: c);
        expect(coreText(es, c, message: 'MSG'), isNot('MSG'), reason: c);
      }
      expect(coreText(es, 'guitar-lead-model-unavailable', args: {'detail': 'x'}), 'Modelo de solista no disponible: x');
    });
    test('modelos y separación con args', () {
      expect(coreText(es, 'model-unavailable-http', args: {'modelName': 'M', 'status': '404'}),
          'No se pudo descargar el modelo «M» (HTTP 404).');
      expect(coreText(en, 'model-unavailable-offline', args: {'modelName': 'M'}), contains('M'));
      expect(coreText(en, 'model-unavailable', args: {'modelName': 'M', 'detail': 'D'}), contains('D'));
      expect(coreText(es, 'model-missing-local', args: {'modelName': 'M', 'path': r'C:\x\model.onnx'}),
          r'Falta el modelo «M»; cópialo en C:\x\model.onnx');
      expect(coreText(en, 'model-missing-local', args: {'modelName': 'M', 'path': 'P'}), contains('copy it to P'));
      expect(coreText(es, 'separation-memory-limit', args: {'gb': '10'}), 'La separación superó el límite de memoria (10 GB).');
      expect(coreText(es, 'separation-helper-failed', args: {'code': '3'}), 'El helper de separación falló (código 3).');
      expect(coreText(es, 'separation-helper-failed', args: {'code': '3', 'tail': 'x'}),
          'El helper de separación falló (código 3). x');
      expect(coreText(en, 'model-unavailable-http', message: 'MSG', args: {'modelName': 'M'}), 'MSG');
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
