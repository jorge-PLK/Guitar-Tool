import '../l10n/app_localizations.dart';

/// Códigos 5.5a-núcleo-2 (indicador de lista y fallo de separación sin audio). `null` si el código no es
/// de este grupo o falta un dato que la frase necesita (entonces `coreText` cae a `message`).
String? coreText5a2(AppLocalizations l, String code, Map<String, Object?> a) {
  int? i(String k) => a[k] is num ? (a[k]! as num).toInt() : null;

  switch (code) {
    case 'playlist-indicator-loading':
      return l.library_plIndLoading;
    case 'playlist-indicator-searching':
      final c = i('current');
      final t = i('total');
      return c == null || t == null ? null : l.library_plIndSearching(c, t);
    case 'playlist-indicator-running':
      final c = i('current');
      final t = i('total');
      return c == null || t == null ? null : l.library_plIndImporting(c, t);
    case 'playlist-indicator-stopped':
      return l.library_plIndStopped;
    case 'playlist-indicator-finished':
      return l.library_plIndFinished;
    case 'playlist-indicator-cancelled':
      return l.library_plIndCancelled;
    case 'separation-audio-missing':
      return l.error_separationAudioMissing;
  }
  return null;
}
