import '../l10n/app_localizations.dart';

/// Códigos 5.5d (Montaje y errores de audio del visor). `null` si el código no es de este grupo o
/// falta `detail` (entonces `coreText` cae a `message`).
String? coreText5d(AppLocalizations l, String code, Map<String, Object?> a) {
  final v = a['detail'];
  final String? detail = v == null || '$v'.isEmpty ? null : '$v';
  String? d(String Function(String) f) => detail == null ? null : f(detail);

  switch (code) {
    case 'montage-preview-failed':
      return d(l.error_montagePreviewFailed);
    case 'montage-preview-video-failed':
      return d((x) => l.error_montagePreviewVideoFailed(l.error_videoFailed(x)));
    case 'montage-preview-compose-failed':
      return d(l.error_montagePreviewComposeFailed);
    case 'montage-audio-mix-failed':
      return d(l.error_montageAudioMixFailed);
    case 'montage-audio-open-failed':
      return d(l.error_montageAudioOpenFailed);
    case 'audio-play-failed':
      return d(l.error_audioPlayFailed);
    case 'audio-open-failed':
      return d(l.error_audioOpenFailed);
    case 'montage-framing-failed':
      return detail;
    case 'montage-export-failed':
      return d(l.error_montageExportFailed);
    case 'montage-stage-mixing':
      return l.error_montageStageMixing;
    case 'montage-stage-encoding':
      return l.error_montageStageEncoding;
    case 'montage-no-video-takes':
      return l.error_montageNoVideoTakes;
    case 'montage-export-running':
      return l.error_montageExportRunning;
    case 'montage-videos-converting':
      return l.error_montageVideosConverting;
    case 'montage-framing-pending':
      return l.error_montageFramingPending;
    case 'montage-take-no-video':
      return l.error_montageTakeNoVideo;
    case 'montage-frame-read-failed':
      return d(l.error_montageFrameReadFailed);
    case 'montage-take-no-frame':
      return l.error_montageTakeNoFrame;
    case 'montage-frame-save-failed':
      return d(l.error_montageFrameSaveFailed);
  }
  return null;
}
