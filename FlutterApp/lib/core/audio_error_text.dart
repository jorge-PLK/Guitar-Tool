import 'package:toneforge/contract/core_message.dart';
import 'package:toneforge/l10n/app_localizations.dart';

import 'core_text.dart';

/// Texto del aviso de salida de audio: traduce por [code] y cae a [fallback] (el `audioError` crudo
/// del núcleo) si el código es nulo o desconocido. Nulo si no hay ninguno de los dos.
String? audioErrorText(AppLocalizations l, String? code, String? fallback) {
  switch (code) {
    case 'not-connected':
      return l.audioErrorNotConnected;
    case 'sample-rate-mismatch':
      return l.audioErrorSampleRate;
    case 'busy':
      return l.audioErrorBusy;
    case 'unavailable':
      return l.audioErrorUnavailable;
  }
  return fallback;
}

/// Igual con un `audioError` `CoreMessage`: el motivo va en `args.code`; sin motivo conocido
/// traduce el propio mensaje por su `code` (envuelto con [wrap] si se da).
String audioMessageText(AppLocalizations l, CoreMessage m, {String Function(String)? wrap}) {
  final Object? c = m.args['code'];
  final String? short = audioErrorText(l, c is String ? c : null, null);
  if (short != null) return short;
  final String t = coreMessageText(l, m);
  return wrap == null ? t : wrap(t);
}
