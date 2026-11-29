import '../l10n/app_localizations.dart';

/// Códigos 5.5c1 (Estudio, modelos y separación). `null` si el código no es de este grupo o falta
/// un dato que la frase necesita (entonces `coreText` cae a `message`).
String? coreText5c(AppLocalizations l, String code, Map<String, Object?> a) {
  String? s(String k) {
    final v = a[k];
    if (v == null) return null;
    final t = '$v';
    return t.isEmpty ? null : t;
  }

  String? d(String Function(String) f) {
    final x = s('detail');
    return x == null ? null : f(x);
  }

  switch (code) {
    case 'backing-no-stems':
      return l.error_backingNoStems;
    case 'study-sections-save-failed':
      return d(l.error_studySectionsSaveFailed);
    case 'study-save-failed':
      return d(l.error_studySaveFailed);
    case 'study-names-save-failed':
      return d(l.error_studyNamesSaveFailed);
    case 'study-guitar-options-save-failed':
      return d(l.error_studyGuitarOptionsSaveFailed);
    case 'guitar-lead-model-unavailable':
      return d(l.error_guitarLeadModelUnavailableDetail) ?? l.error_guitarLeadModelUnavailable;
    case 'model-unavailable-http':
      final n = s('modelName');
      final st = s('status');
      return n == null || st == null ? null : l.error_modelUnavailableHttp(n, st);
    case 'model-unavailable-offline':
      final n = s('modelName');
      return n == null ? null : l.error_modelUnavailableOffline(n);
    case 'model-unavailable':
      final n = s('modelName');
      final x = s('detail');
      return n == null || x == null ? null : l.error_modelUnavailable(n, x);
    case 'model-missing-local':
      final n = s('modelName');
      final p = s('path');
      return n == null || p == null ? null : l.error_modelMissingLocal(n, p);
    case 'separation-helper-missing':
      return l.error_separationHelperMissing;
    case 'separation-memory-limit':
      final g = s('gb');
      return g == null ? null : l.error_separationMemoryLimit(g);
    case 'separation-helper-failed':
      final c = s('code');
      final t = s('tail');
      if (c == null) return null;
      return t == null ? l.error_separationHelperFailed(c) : l.error_separationHelperFailedTail(c, t);
    case 'separation-invalid-input':
      return d(l.error_separationInvalidInput);
    case 'separation-not-finished':
      return l.error_separationNotFinished;
  }
  return null;
}
