import '../l10n/app_localizations.dart';

/// Códigos 5.5c2b (Songsterr). `null` si el código no es de este grupo o falta un dato que la
/// frase necesita (entonces `coreText` cae a `message`). Reutiliza claves `tab_*` ya existentes.
String? coreTextSongsterr(AppLocalizations l, String code, Map<String, Object?> a) {
  String? s(String k) {
    final v = a[k];
    if (v == null) return null;
    final t = '$v';
    return t.isEmpty ? null : t;
  }

  int? n(String k) {
    final v = a[k];
    return v is num ? v.toInt() : null;
  }

  switch (code) {
    case 'songsterr-issue-no-results':
      return l.tab_issueNoResults;
    case 'songsterr-issue-rate-limited':
      return l.tab_issueRateLimited;
    case 'songsterr-issue-offline':
      return l.tab_issueOffline;
    case 'songsterr-issue-format-changed':
      return l.tab_issueFormatChanged;
    case 'songsterr-issue-invalid-link':
      return l.tab_issueInvalidLink;
    case 'songsterr-issue-http':
      final st = n('status');
      return st == null ? null : l.tab_issueHttp(st);
    case 'songsterr-issue-nothing-to-align':
      return l.error_songsterrNothingToAlign;
    case 'songsterr-issue-no-beat-grid':
      return l.error_songsterrNoBeatGrid;
    case 'songsterr-load-unsupported':
      return l.error_songsterrLoadUnsupported;
    case 'songsterr-load-offline':
      return l.error_songsterrLoadOffline;
    case 'songsterr-load-timeout':
      return l.error_songsterrLoadTimeout;
    case 'songsterr-load-cancelled':
      return l.error_songsterrLoadCancelled;
    case 'songsterr-load-http':
      final st = n('status');
      return st == null ? null : l.error_songsterrLoadHttp(st);
    case 'songsterr-issue-other':
    case 'songsterr-working':
      final d = s('detail');
      return d == null ? null : l.error_tabDetail(d);
    case 'songsterr-suggest-automatic':
      return l.tab_sheetSuggestAuto;
    case 'songsterr-reading':
      return l.tab_sheetWorkingRead;
    case 'songsterr-downloading':
      return l.tab_sheetWorkingDownload;
    case 'songsterr-aligning':
      return l.error_songsterrAligning;
    case 'songsterr-pairing-intro':
      return l.tab_sheetPairingHelp;
    case 'songsterr-percent':
      final p = n('n');
      return p == null ? null : l.error_songsterrPercent(p);
    case 'songsterr-unmeasured':
      return l.tab_sheetConfidenceUnmeasured;
    case 'songsterr-extra-tracks':
      final e = s('extra');
      return e == null ? null : l.tab_sheetExtraTracks(e);
    case 'songsterr-grid-save-failed':
      final d = s('detail');
      return d == null ? null : l.error_songsterrGridSaveFailed(d);
  }
  return null;
}
