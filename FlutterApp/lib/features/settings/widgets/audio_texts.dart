import 'package:flutter/foundation.dart' show listEquals;
import 'package:intl/intl.dart';
import 'package:toneforge/contract/audio.dart';
import 'package:toneforge/l10n/app_localizations.dart';
import 'package:toneforge/widgets/tf_dropdown.dart';

String deviceLabel(AppLocalizations l, AudioDeviceItem d) => d.connected
    ? l.settings_audio_deviceOption(d.name, d.channels)
    : l.settings_audio_deviceDisconnected(d.name);

/// Opciones de un selector de dispositivo: `null` primero (sistema / ninguna) y, si el elegido ya
/// no está en la lista, su entrada «Dispositivo elegido · desconectado».
List<TfDropdownItem<String?>> deviceItems(
  AppLocalizations l,
  List<AudioDeviceItem> devices,
  String? chosen, {
  required String nullLabel,
}) =>
    <TfDropdownItem<String?>>[
      TfDropdownItem<String?>(value: null, label: nullLabel),
      for (final AudioDeviceItem d in devices)
        TfDropdownItem<String?>(value: d.uid, label: deviceLabel(l, d)),
      if (chosen != null && !devices.any((AudioDeviceItem d) => d.uid == chosen))
        TfDropdownItem<String?>(
          value: chosen,
          label: l.settings_audio_deviceDisconnected(l.settings_audio_chosenFallback),
        ),
    ];

String backingLabel(AppLocalizations l, AudioBacking b) =>
    l.settings_audio_backingChoice('${b.left}', '${b.right}');

String guitarLabel(AppLocalizations l, AudioGuitarChoice g) {
  final List<int>? c = g.channels;
  if (c == null || c.isEmpty) return g.label;
  if (c.length == 1) return l.settings_audio_inputN(c[0]);
  return l.settings_audio_inputsNM(c[0], c[1]);
}

int guitarIndex(AudioSettings s) {
  final int i = s.guitarChoices
      .indexWhere((AudioGuitarChoice g) => g.channels != null && listEquals(g.channels, s.guitarIn));
  // Sin «Sin asignar» (M-7): si el valor no está en las opciones, se muestra la primera.
  return i >= 0 || s.guitarChoices.isEmpty ? i : 0;
}

int backingIndex(AudioSettings s) => s.backingChoices
    .indexWhere((AudioBacking b) => b.left == s.backingOut.left && b.right == s.backingOut.right);

/// Etiqueta de [rate] según la lista de frecuencias permitidas (la compone el núcleo), o null.
String? rateLabel(AudioSettings s, double rate) {
  for (final AudioSampleRate r in s.allowedSampleRates) {
    if (r.rate.round() == rate.round()) return r.label;
  }
  return null;
}

/// «Calibrada · 2,05 ms · 3 feb 2026». Sin fecha o sin formato de fecha cargado, usa el ISO.
String calibratedText(AppLocalizations l, AudioCalibrationSummary c) {
  final double ms = ((c.latencyMS ?? 0) * 100).round() / 100;
  final String raw = c.date ?? '';
  String date = raw.length >= 10 ? raw.substring(0, 10) : raw;
  final DateTime? t = DateTime.tryParse(raw);
  if (t != null) {
    try {
      date = DateFormat.yMMMd(l.localeName).format(t.toLocal());
    } on Object {
      // Sin datos de fecha del idioma: se queda el ISO.
    }
  }
  return l.settings_audio_calibrated(ms, date);
}
