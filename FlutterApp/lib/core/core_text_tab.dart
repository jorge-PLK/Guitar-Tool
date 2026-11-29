import '../l10n/app_localizations.dart';

/// Códigos 5.5c2a (Tablatura). `null` si el código no es de este grupo o falta un dato que la
/// frase necesita (entonces `coreText` cae a `message`).
String? coreTextTab(AppLocalizations l, String code, Map<String, Object?> a) {
  String? s(String k) {
    final v = a[k];
    if (v == null) return null;
    final t = '$v';
    return t.isEmpty ? null : t;
  }

  String? one(String k, String Function(String) f) {
    final x = s(k);
    return x == null ? null : f(x);
  }

  switch (code) {
    case 'tab-missing-track':
      return l.error_tabMissingTrack;
    case 'tab-unknown-track':
      return one('track', l.error_tabUnknownTrack);
    case 'tab-bad-source':
      return l.error_tabBadSource;
    case 'tab-no-library':
      return l.error_tabNoLibrary;
    case 'tab-source-save-failed':
      return one('detail', l.error_tabSourceSaveFailed);
    case 'tab-no-score':
      return l.error_tabNoScore;
    case 'tab-not-ready-transcribe':
      return l.error_tabNotReadyTranscribe;
    case 'tab-track-not-transcribable':
      return one('track', l.error_tabTrackNotTranscribable);
    case 'tab-unknown-span-action':
      return one('action', l.error_tabUnknownSpanAction);
    case 'tab-position-not-in-score':
      return l.error_tabPositionNotInScore;
    case 'tab-not-ready':
      return l.error_tabNotReady;
    case 'tab-value-not-digit':
      return l.error_tabValueNotDigit;
    case 'tab-unknown-drum-piece':
      return one('piece', l.error_tabUnknownDrumPiece);
    case 'tab-unknown-ornament':
      return one('name', l.error_tabUnknownOrnament);
    case 'tab-missing-track-preset':
      return l.error_tabMissingTrackPreset;
    case 'tab-unknown-edit-op':
      return one('op', l.error_tabUnknownEditOp);
    case 'tab-no-score-to-export':
      return l.error_tabNoScoreToExport;
    case 'tab-bad-base64':
      return l.error_tabBadBase64;
    case 'tab-export-save-failed':
      final f = s('file');
      final d = s('detail');
      return f == null || d == null ? null : l.error_tabExportSaveFailed(f, d);
    case 'tab-notice-redone':
      return one('redone', l.error_tabNoticeRedone);
    case 'tab-notice-transcription':
      final sh = s('shifted');
      final dr = s('dropped');
      if (sh != null && dr != null) return l.error_tabNoticeTranscriptionBoth(sh, dr);
      if (sh != null) return l.error_tabNoticeTranscriptionShifted(sh);
      if (dr != null) return l.error_tabNoticeTranscriptionDropped(dr);
      return null;
    case 'songsterr-warning':
    case 'tab-open-failed':
    case 'tab-transcribe-failed':
    case 'tab-score-build-failed':
    case 'tab-edit-failed':
    case 'tab-synth-failed':
      return one('detail', l.error_tabDetail);
    case 'tab-soundfont-missing':
      return one('path', l.error_tabSoundfontMissing);
    case 'tab-flash-no-hits':
      return l.error_tabFlashNoHits;
    case 'tab-flash-no-notes':
      return l.error_tabFlashNoNotes;
    case 'tab-flash-tuning-report':
      final sh = s('shifted');
      final dr = s('dropped');
      return sh == null || dr == null ? null : l.error_tabFlashTuningReport(sh, dr);
    case 'tab-flash-save-failed':
      return one('detail', l.error_tabFlashSaveFailed);
    case 'tab-flash-synth-failed':
      return one('detail', l.error_tabFlashSynthFailed);
    case 'tab-flash-exported':
      return one('file', l.error_tabFlashExported);
    case 'tab-edit-nothing-selected':
      return l.error_tabEditNothingSelected;
    case 'tab-edit-wrong-track-kind':
      return l.error_tabEditWrongTrackKind;
    case 'tab-edit-no-string':
      return l.error_tabEditNoString;
    case 'tab-edit-fret-range':
      return l.error_tabEditFretRange;
    case 'tab-edit-string-occupied':
      return l.error_tabEditStringOccupied;
    case 'tab-edit-invalid-position':
      return l.error_tabEditInvalidPosition;
    case 'tab-edit-invalid-duration':
      return l.error_tabEditInvalidDuration;
    case 'tab-edit-no-tie-origin':
      return l.error_tabEditNoTieOrigin;
  }
  return null;
}
