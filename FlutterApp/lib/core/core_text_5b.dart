import 'package:intl/intl.dart';

import '../l10n/app_localizations.dart';
import 'core_text.dart';

/// Códigos 5.5b (Grabar, visor, audio, vídeo y Ajustes). `null` si el código no es de este grupo o
/// falta un dato que la frase necesita (entonces `coreText` cae a `message`).
String? coreText5b(AppLocalizations l, String code, Map<String, Object?> a) {
  String? s(String k) {
    final v = a[k];
    if (v == null) return null;
    final t = '$v';
    return t.isEmpty ? null : t;
  }

  double? n(String k) => a[k] is num ? (a[k]! as num).toDouble() : null;

  // «44,1 kHz» / «48 kHz» según la locale.
  String? khz(String k) {
    final hz = n(k);
    if (hz == null) return null;
    return '${NumberFormat.decimalPattern(l.localeName).format(hz / 1000)} kHz';
  }

  String? d(String Function(String) f) {
    final v = s('detail');
    return v == null ? null : f(v);
  }

  if (code.startsWith('audio-block-')) return _audioBlock(l, code.substring(12), a);
  switch (code) {
    case 'calibration-row-latency':
      final ms = n('ms');
      final sm = n('samples');
      return ms == null || sm == null ? null : l.error_calRowLatency(ms, sm);
    case 'calibration-row-spread':
      final ms = n('ms');
      final sm = n('samples');
      return ms == null || sm == null ? null : l.error_calRowSpread(ms, sm);
    case 'calibration-row-rig-delay':
      final ms = n('ms');
      return ms == null ? null : l.error_calRowRigDelay(ms);
    case 'calibration-row-rig-delay-none':
      return l.error_calRowRigDelayNone;
    case 'calibration-row-corrected-takes':
      final c = n('count');
      return c == null ? null : l.error_calRowCorrectedTakes(c.toInt());
    case 'calibration-failure-noSignal':
      return l.settings_cal_noSignalTitle;
    case 'calibration-failure-saturated':
      return l.settings_cal_saturatedTitle;
    case 'calibration-failure-unstable':
      final ms = n('spreadMS');
      return ms == null ? null : l.settings_cal_unstableTitle(ms);
    case 'calibration-hint-noSignal':
      return l.settings_cal_noSignalHint;
    case 'calibration-hint-saturated':
      return l.settings_cal_saturatedHint;
    case 'calibration-hint-unstable':
      return l.settings_cal_unstableHint;
    case 'session-interrupted':
      final r = interruptionReasonText(l, a);
      return r == null ? null : l.error_internal(r);
    case 'calibration-failed':
    case 'session-open-failed':
    case 'model-failed':
      return d(l.error_internal);
    case 'calibration-save-failed':
      return d(l.error_calibrationSaveFailed);
    case 'calibration-no-settings':
      return l.error_calibrationNoSettings;
    case 'audio-rate-mismatch':
      final dv = khz('deviceHz');
      final w = khz('workingHz');
      return dv == null || w == null ? null : l.settings_audio_rateMismatch(dv, w);
    case 'audio-rate-mismatch-hint':
      return l.settings_audio_rateMismatchHint;
    case 'audio-rate-use-device':
      final h = khz('hz');
      return h == null ? null : l.settings_audio_useRate(h);
    case 'profile-save-failed':
      return d(l.error_profileSaveFailed);
    case 'host-rate-mismatch':
      final w = khz('workingHz');
      return w == null ? null : l.error_hostRateMismatch(w);
    case 'host-no-stems':
      return l.error_hostNoStems;
    case 'host-device-failed':
      return d(l.error_hostDeviceFailed);
    case 'take-save-failed':
      // Sin `detail` en el respaldo: «No se pudo guardar la toma.» del núcleo.
      return d(l.error_takeSaveFailed);
    case 'record-start-failed':
      return d(l.error_recordStartFailed);
    case 'take-cut':
      return l.record_noticeStopped;
    case 'take-interrupted':
      final r = interruptionReasonText(l, a);
      return r == null ? null : l.error_takeInterrupted(r);
    case 'take-rig-delay-unreliable':
      return l.error_takeRigDelayUnreliable;
    case 'take-no-sink':
      return l.error_takeNoSink;
    case 'record-device-closed':
      return l.record_errDeviceClosed;
    case 'record-no-camera-frames':
      return l.record_noticeNoFrames;
    case 'record-failed':
      return d(l.error_recordFailed);
    case 'punch-take-not-found':
      return l.record_errPunchTake;
    case 'project-orphan-takes':
      return l.error_projectOrphanTakes;
    case 'take-delete-failed':
      return d(l.error_takeDeleteFailed);
    case 'load-stems-failed':
      return d(l.error_loadStemsFailed);
    case 'load-audio-output-failed':
      return d(l.error_loadAudioOutputFailed);
    case 'load-takes-failed':
      return d(l.error_loadTakesFailed);
    case 'take-project-save-failed':
      return d(l.error_takeProjectSaveFailed);
    case 'take-project-save-unsupported':
      return l.error_takeProjectSaveUnsupported;
    case 'record-camera-none':
      return l.error_recordCameraNone;
    case 'record-camera-chosen-missing':
      return l.error_recordCameraChosenMissing;
    case 'record-camera-disconnected':
      return l.error_recordCameraDisconnected;
    case 'record-camera-open-failed':
      return d(l.error_recordCameraOpenFailed);
    case 'preview-camera-none':
      return l.error_previewCameraNone;
    case 'preview-camera-chosen-missing':
      return l.error_previewCameraChosenMissing;
    case 'preview-camera-denied':
      return l.error_previewCameraDenied;
    case 'preview-camera-open-failed':
      return d(l.error_previewCameraOpenFailed);
    case 'camera-privacy-open-failed':
      return d(l.error_cameraPrivacyOpenFailed);
    case 'project-read-failed':
      return d(l.error_projectReadFailed);
    case 'take-no-audio':
      return l.error_takeNoAudio;
    case 'take-load-failed':
      return d(l.error_takeLoadFailed);
    case 'video-failed':
      return d(l.error_videoFailed);
    case 'video-unreadable':
      return d(l.error_videoUnreadable);
    case 'video-ffmpeg-failed':
      return d(l.error_videoFfmpegFailed);
    case 'video-verification-failed':
      return d(l.error_videoVerificationFailed);
  }
  return null;
}

/// Frase de `args.reason` de `session-interrupted` / `take-interrupted`; motivo desconocido: `args.detail`;
/// sin ninguno de los dos, `null` (el llamador cae a `message`).
String? interruptionReasonText(AppLocalizations l, Map<String, Object?> a) {
  switch (a['reason']) {
    case 'device-disconnected':
      return l.error_audioReasonDeviceDisconnected;
    case 'sample-rate-changed':
      final hz = a['rateHz'];
      if (hz is num) {
        final k = '${NumberFormat.decimalPattern(l.localeName).format(hz / 1000)} kHz';
        return l.error_audioReasonSampleRateChanged(k);
      }
  }
  final dt = a['detail'];
  return dt is String && dt.isNotEmpty ? dt : null;
}

/// Motivo de `{audio,record}-block-session-unavailable`: reason directo, o el `code` de otro mensaje con
/// `args.reasonArgs`; desconocido: `args.detail`; sin datos, `null`.
String? sessionUnavailableReasonText(AppLocalizations l, Map<String, Object?> a) {
  final r = a['reason'];
  if (r == 'device-not-open') return l.error_audioReasonDeviceNotOpen;
  if (r == 'backing-not-playing') return l.error_audioReasonBackingNotPlaying;
  final dt = a['detail'];
  final detail = dt is String && dt.isNotEmpty ? dt : null;
  if (r is String && r.isNotEmpty) {
    final ra = a['reasonArgs'];
    final t = coreText(l, r, message: detail, args: ra is Map ? ra.cast<String, Object?>() : null);
    // Sin `detail` y código desconocido, coreText devuelve «Error desconocido»: eso es «sin datos».
    return detail == null && t == l.error_unknown ? null : t;
  }
  return detail;
}

String? _audioBlock(AppLocalizations l, String reason, Map<String, Object?> a) {
  switch (reason) {
    case 'busy':
      return l.settings_audio_block_busy;
    case 'invalid-channels':
      return l.settings_audio_block_invalidChannels;
    case 'input-disconnected':
      return l.settings_audio_block_inputDisconnected;
    case 'loop':
      return l.settings_audio_block_loop;
    case 'no-guitar-input':
      return l.settings_audio_block_noGuitarInput;
    case 'no-input-device':
      return l.settings_audio_block_noInputDevice;
    case 'output-disconnected':
      return l.settings_audio_block_outputDisconnected;
    case 'rate-mismatch':
      final dv = a['deviceHz'];
      final w = a['workingHz'];
      if (dv is! num || w is! num) return null;
      return l.settings_audio_block_rateMismatch(dv / 1000, w / 1000);
    case 'session-unavailable':
      final r = sessionUnavailableReasonText(l, a);
      return r == null ? null : l.settings_audio_block_sessionUnavailable(r);
    case 'speed':
      final r = a['rate'];
      return r is num ? l.settings_audio_block_speed(r) : null;
  }
  return null;
}
