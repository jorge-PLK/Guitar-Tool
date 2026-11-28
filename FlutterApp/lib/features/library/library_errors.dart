import 'package:flutter/widgets.dart';
import 'package:toneforge/core/core_client.dart';
import 'package:toneforge/core/core_text.dart';
import 'package:toneforge/l10n/app_localizations.dart';
import 'package:toneforge/widgets/tf_alert.dart';

/// Aviso modal de un solo botón con el error traducido. [title] específico (p. ej. «No se pudo
/// eliminar del disco»); sin él, el título genérico.
Future<void> showCoreErrorAlert(BuildContext context, CoreError error, {String? title, String? message}) {
  final l = AppLocalizations.of(context);
  return showTfAlert(
    context: context,
    title: title ?? l.library_noticeTitle,
    message: message ?? coreErrorText(l, error),
    okLabel: l.library_noticeOk,
  );
}
