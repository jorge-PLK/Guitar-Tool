import 'package:toneforge/contract/playlist_info.dart' show PlaylistErrorInfo;
import 'package:toneforge/core/core_client.dart' show Json;
import 'package:toneforge/core/core_text.dart';
import 'package:toneforge/features/library/link_import_store.dart';
import 'package:toneforge/l10n/app_localizations.dart';

/// Códigos de `SourceError` (trabajos, listas): se pintan con [sourceErrorTexts].
const Set<String> _sourceCodes = {
  'offline', 'unsupported-link', 'age-restricted', 'region', 'private-video', 'removed', 'no-audio-format',
  'extractor-broken', 'ffmpeg-failed', 'launch-failed', 'http-status', 'timed-out', 'checksum-mismatch',
  'update-failed', 'rate-limited', 'no-audio-produced', 'helper-missing',
};

/// Texto de un mensaje del núcleo que puede ser un error de fuente (`jobs.error`, `playlist.error`,
/// `update.error`): título y detalle si lo es; si no, [coreText].
String sourceOrCoreText(AppLocalizations l, String code, String message, Json args) {
  if (!_sourceCodes.contains(code)) return coreText(l, code, message: message, args: args);
  final t = sourceErrorTexts(l, LinkImportError(code: code, message: message, args: args));
  return t.detail.isEmpty ? t.title : '${t.title}\n${t.detail}';
}

/// Título y detalle de un error de tema o de sesión de lista (`PlaylistErrorInfo`), por código.
({String title, String detail}) playlistErrorTexts(AppLocalizations l, PlaylistErrorInfo e) {
  final msg = e.detail.isEmpty ? e.title : '${e.title}\n${e.detail}';
  return sourceErrorTexts(l, LinkImportError(code: e.code, message: msg, args: e.args));
}

/// Título y detalle de un error de fuente (`SourceError`, LinkImportSheet.swift:405-437).
/// El error del núcleo trae `code` y `message` (`«título\ndetalle»`): se traduce por `code`
/// y los datos dinámicos se leen de `args` (`version`, `name`, `status`, `retryAfter`, `detail`); si
/// faltan se cae a `message`.
({String title, String detail}) sourceErrorTexts(AppLocalizations l, LinkImportError error) {
  final msg = error.message;
  switch (error.code) {
    case 'offline':
      return (title: l.library_srcOfflineTitle, detail: l.library_srcOfflineDetail);
    case 'unsupported-link':
      return (title: l.library_srcUnsupportedTitle, detail: l.library_importSupported);
    case 'spotify-missing-credentials':
      return (title: l.library_spotifyMissingCredentials, detail: '');
    case 'spotify-rejected':
      return (title: l.library_spotifyRejected, detail: '');
    case 'spotify-rate-limited':
      final wait = _int(error.args['retryAfter']);
      return (
        title: wait == null ? msg : l.library_spotifyRateLimited(wait),
        detail: '',
      );
    case 'spotify-offline':
      return (title: l.library_spotifyOffline, detail: '');
    case 'spotify-bad-response':
      return (title: l.library_spotifyBadResponse, detail: '');
    case 'spotify-unreadable':
      return (title: l.library_srcSpotifyUnreadableTitle, detail: l.library_srcSpotifyUnreadableDetail);
    case 'age-restricted':
      return (title: l.library_srcAgeRestrictedTitle, detail: l.library_srcAgeRestrictedDetail);
    case 'region':
      return (title: l.library_srcRegionTitle, detail: l.library_srcRegionDetail);
    case 'private-video':
      return (title: l.library_srcPrivateTitle, detail: l.library_srcPrivateDetail);
    case 'removed':
      return (title: l.library_srcRemovedTitle, detail: l.library_srcRemovedDetail);
    case 'no-audio-format':
      return (title: l.library_srcNoAudioFormatTitle, detail: l.library_srcNoAudioFormatDetail);
    case 'extractor-broken':
      final version = _str(error.args['version']);
      final detail = _str(error.args['detail']) ?? '';
      return (
        title: version == null
            ? l.library_srcExtractorBrokenTitle
            : l.library_srcExtractorBrokenTitleVersion(version),
        detail: detail.isEmpty ? l.library_srcExtractorBrokenDetail : detail,
      );
    case 'ffmpeg-failed':
      return (title: l.library_srcFfmpegFailedTitle, detail: _lastLines(_str(error.args['detail']) ?? msg));
    case 'helper-missing':
      final name = _str(error.args['name']);
      return (
        title: l.library_srcHelperMissingTitle,
        detail: name == null ? msg : l.library_srcHelperMissingDetail(name),
      );
    case 'launch-failed':
      return (title: l.library_srcLaunchFailedTitle, detail: _lastLines(_str(error.args['detail']) ?? msg));
    case 'http-status':
      final code = _int(error.args['status']);
      return (
        title: l.library_srcHttpStatusTitle,
        detail: code == null ? msg : l.library_srcHttpStatusDetail(code),
      );
    case 'timed-out':
      return (title: l.library_srcTimedOutTitle, detail: l.library_srcTimedOutDetail);
    case 'cancelled':
      return (title: l.library_srcCancelledTitle, detail: '');
    case 'checksum-mismatch':
      return (title: l.library_srcChecksumTitle, detail: l.library_srcChecksumDetail);
    case 'update-failed':
      return (title: l.library_srcUpdateFailedTitle, detail: _lastLines(_str(error.args['detail']) ?? msg));
    case 'rate-limited':
      return (title: l.library_srcRateLimitedTitle, detail: l.library_srcRateLimitedDetail);
    case 'no-audio-produced':
      return (title: l.library_srcNoAudioProducedTitle, detail: l.library_srcNoAudioProducedDetail);
    default:
      return (title: l.library_importFailTitle, detail: msg);
  }
}

String _lastLines(String m) {
  final lines = m.trim().split('\n');
  return lines.sublist(lines.length > 4 ? lines.length - 4 : 0).join('\n');
}

int? _int(Object? v) => v is num ? v.toInt() : null;

String? _str(Object? v) => v is String && v.isNotEmpty ? v : null;
