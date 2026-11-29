import '../contract/core_message.dart';
import '../l10n/app_localizations.dart';
import 'core_client.dart';
import 'core_text_5a2.dart';
import 'core_text_5b.dart';
import 'core_text_5c.dart';
import 'core_text_5d.dart';
import 'core_text_songsterr.dart';
import 'core_text_tab.dart';

/// Texto de un mensaje del núcleo `{code, message, args}`: traduce por `code` con `args`; sin
/// coincidencia (o si falta un dato que la frase necesita) cae a [message] y, vacío, a «Error desconocido».
/// Las claves de contexto `library_err*` valen para los códigos que ya tenían una.
String coreText(AppLocalizations l, String code, {String? message, Map<String, Object?>? args}) {
  final a = args ?? const <String, Object?>{};
  String? s(String k) {
    final v = a[k];
    if (v == null) return null;
    final t = '$v';
    return t.isEmpty ? null : t;
  }

  String? t;
  switch (code) {
    case 'busy':
      t = l.library_errBusy;
    case 'work-in-progress':
      t = l.library_errWorkInProgress;
    case 'unsafe-deletion':
      t = l.library_errUnsafeDeletion;
    case 'not-found':
      t = l.library_errProjectNotFound;
    case 'duplicate':
      t = l.library_errDuplicate;
    case 'empty-title':
      t = l.library_errTitleEmptyBody;
    case 'spotify-rejected':
      t = l.library_spotifyRejected;
    case 'spotify-rate-limited':
      final w = a['retryAfter'];
      if (w is num) t = l.library_spotifyRateLimited(w.toInt());
    case 'import-notice-m4a-fallback':
      t = l.error_importNoticeM4aFallback;
    case 'separation-failed':
      final d = s('detail');
      if (d != null) t = l.error_separationFailed(d);
    case 'analysis-failed':
      final d = s('detail');
      if (d != null) t = l.error_analysisFailed(d);
    case 'guitar-split-failed':
      final d = s('detail');
      if (d != null) t = l.error_guitarSplitFailed(d);
    case 'video-conversion-failed':
      final d = s('detail');
      if (d != null) t = l.error_videoConversionFailed(d);
    case 'playlist-separate-failed':
      final title = s('title');
      final d = s('detail');
      if (title != null && d != null) t = l.error_playlistSeparateFailed(title, d);
    case 'import-unsupported-format':
      final n = s('name');
      if (n != null) t = l.error_importUnsupportedFormat(n);
    case 'import-file-not-found':
      final p = s('path');
      if (p != null) t = l.error_importFileNotFound(p);
    case 'take-not-found':
      final id = s('takeId');
      if (id != null) t = l.error_takeNotFound(id);
    case 'take-audio-missing':
      t = l.error_takeAudioMissing;
    case 'delete-failed':
      final d = s('detail');
      if (d != null) t = l.error_deleteFailed(d);
    case 'trash-failed':
      final d = s('detail');
      if (d != null) t = l.error_trashFailed(d);
    case 'internal':
      final d = s('detail');
      if (d != null) t = l.error_internal(d);
    case 'relocate-in-progress':
      t = l.error_relocateInProgress;
    case 'project-folder-missing':
      t = l.error_projectFolderMissing;
    case 'library-reveal-failed':
      final d = s('detail');
      if (d != null) t = l.error_libraryRevealFailed(d);
    case 'reveal-file-failed':
      final d = s('detail');
      if (d != null) t = l.error_revealFileFailed(d);
    case 'no-projects-folder':
      final p = s('path');
      t = p == null ? l.error_noProjectsFolder : l.error_projectsFolderMissing(p);
    case 'projects-folder-save-failed':
      final d = s('detail');
      if (d != null) t = l.error_projectsFolderSaveFailed(d);
    case 'playlist-item-not-found':
      final id = s('id');
      if (id != null) t = l.error_playlistItemNotFound(id);
    case 'playlist-candidate-not-found':
      t = l.error_playlistCandidateNotFound;
  }
  t ??= coreText5a2(l, code, a);
  t ??= coreText5b(l, code, a);
  t ??= coreText5d(l, code, a);
  t ??= coreText5c(l, code, a);
  t ??= coreTextTab(l, code, a);
  t ??= coreTextSongsterr(l, code, a);
  if (t != null) return t;
  final m = message?.trim() ?? '';
  return m.isEmpty ? l.error_unknown : message!;
}

String coreErrorText(AppLocalizations l, CoreError e) =>
    coreText(l, e.code, message: e.message, args: e.args);

String coreMessageText(AppLocalizations l, CoreMessage m) =>
    coreText(l, m.code, message: m.message, args: m.args);
