// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get commonAnchor => '';

  @override
  String get common_accept => 'Aceptar';

  @override
  String get common_cancel => 'Cancelar';

  @override
  String get common_delete => 'Borrar';

  @override
  String get shellAnchor => '';

  @override
  String get shell_appTitle => 'ToneForge';

  @override
  String get shell_logoForge => 'Forge';

  @override
  String get shell_logoTone => 'Tone';

  @override
  String get shell_navBacking => 'Backing track';

  @override
  String get shell_navLibrary => 'Biblioteca';

  @override
  String get shell_navMontage => 'Montaje';

  @override
  String get shell_navRecord => 'Grabar';

  @override
  String get shell_navSettings => 'Ajustes';

  @override
  String get shell_navTab => 'Tablatura';

  @override
  String get shell_selectedThemeHelp => 'Abrir la página del tema';

  @override
  String shell_selectedThemeLabel(String title) {
    return 'Tema seleccionado: $title';
  }

  @override
  String get shell_deviceConnected => 'Conectado';

  @override
  String get shell_deviceNotConnected => 'Sin conectar';

  @override
  String get shell_deviceDefault => 'Por defecto';

  @override
  String get libraryAnchor => '';

  @override
  String get library_artistsBack => 'Artistas';

  @override
  String library_artistTileLabel(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count temas',
      one: '1 tema',
    );
    return '$name, $_temp0';
  }

  @override
  String library_artistTrackCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count temas',
      one: '1 tema',
    );
    return '$_temp0';
  }

  @override
  String get library_cancel => 'Cancelar';

  @override
  String library_cleanConfirm(String bytes) {
    return 'Limpiar $bytes';
  }

  @override
  String library_cleanMessage(String bytes) {
    return 'Se borrarán tomas descartadas y stems por $bytes. Los stems se pueden volver a generar.';
  }

  @override
  String get library_cleanTitleAll => 'Limpiar toda la biblioteca';

  @override
  String library_cleanTitle(String title) {
    return 'Limpiar «$title»';
  }

  @override
  String get library_colSong => 'Tema / Artista';

  @override
  String get library_colState => 'Estado';

  @override
  String get library_colTakes => 'Tomas';

  @override
  String get library_deleteButton => 'Eliminar…';

  @override
  String get library_deleteLabel => 'Eliminar';

  @override
  String get library_deleteTooltip => 'Eliminar…';

  @override
  String get library_detailBack => 'Biblioteca';

  @override
  String get library_duplicateMessage =>
      'Ya hay un proyecto con el mismo audio (mismo SHA-256) o con el mismo vídeo de origen. ¿Quieres abrirlo?';

  @override
  String get library_duplicateOpen => 'Abrir el existente';

  @override
  String get library_duplicateTitle => 'Este tema ya está en la biblioteca';

  @override
  String get library_editSheetTitle => 'Corregir título y artista';

  @override
  String get library_editTooltip => 'Editar título y artista';

  @override
  String get library_emptyBody =>
      'Importa un wav, flac o mp3, arrástralo a esta ventana o pega un enlace de YouTube o Spotify.';

  @override
  String get library_emptyTitle => 'Todavía no hay temas';

  @override
  String get library_errBusy =>
      'El tema está ocupado (separándose o reconvirtiéndose).';

  @override
  String get library_errCancel => 'No se pudo cancelar';

  @override
  String get library_errClean => 'No se pudo limpiar';

  @override
  String get library_errDelete => 'No se pudo eliminar del disco';

  @override
  String get library_errDuplicate => 'Ese tema ya está en la biblioteca.';

  @override
  String library_errImportFile(String file) {
    return 'No se pudo importar $file';
  }

  @override
  String get library_errOpen => 'No se pudo abrir el tema';

  @override
  String get library_errProjectNotFound =>
      'No se encuentra el proyecto en la carpeta.';

  @override
  String get library_errSave => 'No se pudo guardar el título';

  @override
  String library_errSeparate(String title) {
    return 'No se pudo separar $title';
  }

  @override
  String get library_errSeparateBar => 'No se pudo separar';

  @override
  String get library_errTitleEmptyBody => 'El título no puede quedar vacío.';

  @override
  String get library_errTitleEmptyTitle => 'Falta el título';

  @override
  String library_errTrashBody(String error) {
    return '$error No se ha borrado nada; te queda «Eliminar del disco».';
  }

  @override
  String get library_errTrashTitleMac => 'No se pudo mover a la Papelera';

  @override
  String get library_errTrashTitleWindows =>
      'No se pudo mover a la Papelera de reciclaje';

  @override
  String get library_errUnsafeDeletion =>
      'La carpeta del tema no es un proyecto válido de la biblioteca; no se ha borrado nada.';

  @override
  String get library_errWorkInProgress =>
      'Hay una separación en curso o en cola.';

  @override
  String get library_fieldArtist => 'Artista';

  @override
  String get library_fieldTitle => 'Título';

  @override
  String get library_firstRunBody =>
      'Cada tema vive en su propia carpeta, con sus stems, tomas y vídeo. Puedes cambiarla más tarde en Ajustes.';

  @override
  String get library_firstRunChoose => 'Elegir carpeta…';

  @override
  String library_firstRunProposal(String path) {
    return 'Propuesta: $path';
  }

  @override
  String get library_firstRunTitle => 'Elige tu carpeta de proyectos';

  @override
  String get library_importAlreadyLatest =>
      'yt-dlp ya es la última versión: YouTube ha cambiado algo y hay que esperar a que se corrija. Mientras, importa el fichero a mano (Importar tema > Desde fichero…).';

  @override
  String get library_importButton => 'Importar tema';

  @override
  String get library_importCancel => 'Cancelar';

  @override
  String get library_importCandidatesLabel => 'CANDIDATOS EN YOUTUBE';

  @override
  String get library_importChipClose => 'cercano';

  @override
  String get library_importChipInLibrary => 'En la biblioteca';

  @override
  String get library_importChipLive => 'directo';

  @override
  String get library_importChoose => 'Elegir';

  @override
  String get library_importClose => 'Cerrar';

  @override
  String get library_importConverting => 'Convirtiendo a WAV…';

  @override
  String get library_importDone => 'Tema importado';

  @override
  String get library_importDownloading => 'Descargando audio…';

  @override
  String get library_importFailTitle => 'No se pudo importar';

  @override
  String get library_importFile => 'Importar fichero…';

  @override
  String get library_importGo => 'Importar';

  @override
  String get library_importImporting => 'Importando en la biblioteca…';

  @override
  String library_importing(String percent) {
    return 'Importando $percent';
  }

  @override
  String get library_importLinkHint => 'Pega un enlace o busca en Spotify';

  @override
  String get library_importListenTooltip => 'Oír en Spotify';

  @override
  String get library_importManualAdd => 'Añadir';

  @override
  String get library_importManualHint => 'https://www.youtube.com/watch?v=…';

  @override
  String get library_importManualLabel =>
      '¿Ninguno convence? Pega un enlace de YouTube';

  @override
  String library_importNoClose(int seconds) {
    return 'Ningún candidato queda a $seconds s o menos de la duración de Spotify. Elige con cuidado o pega a mano un enlace de YouTube.';
  }

  @override
  String get library_importNoResults =>
      'La búsqueda no ha dado resultados. Pega a mano un enlace de YouTube.';

  @override
  String get library_importOpen => 'Abrir';

  @override
  String get library_importOpenBrowser => 'Abrir en el navegador';

  @override
  String get library_importOtherLink => 'Probar con otro enlace';

  @override
  String get library_importPasteYt => 'Pegar un enlace de YouTube';

  @override
  String library_importPossible(String name) {
    return 'Puede que ya lo tengas: $name';
  }

  @override
  String get library_importPreparing => 'Preparando…';

  @override
  String get library_importReadingMeta => 'Leyendo metadatos…';

  @override
  String get library_importRepeatedBody => 'No se busca ni se descarga nada.';

  @override
  String get library_importRepeatedTitle => 'Ya está en la biblioteca';

  @override
  String get library_importRetry => 'Reintentar';

  @override
  String get library_importSearchingYt => 'Buscando en YouTube…';

  @override
  String get library_importSlow => 'Suele tardar unos 9 s.';

  @override
  String library_importSpotifyDuration(String duration) {
    return 'Spotify: $duration';
  }

  @override
  String library_importSpotifyNone(String query) {
    return 'Spotify no ha encontrado nada para «$query»';
  }

  @override
  String get library_importSupported =>
      'Se admiten enlaces de un vídeo de YouTube (youtube.com/watch, youtu.be, music.youtube.com) y de una canción de Spotify (open.spotify.com/track o spotify:track), además de listas de YouTube (youtube.com/playlist) y listas o álbumes de Spotify (open.spotify.com/playlist, open.spotify.com/album). Episodios no.';

  @override
  String get library_importTitleEmpty => 'Importar tema';

  @override
  String get library_importTitleLink => 'Importar desde enlace';

  @override
  String get library_importTitleList => 'Importar lista';

  @override
  String get library_importUpdateRetry => 'Actualizar y reintentar';

  @override
  String get library_importUpdating => 'Actualizando yt-dlp…';

  @override
  String get library_importVideoLabel => 'VÍDEO A IMPORTAR';

  @override
  String get library_infoDuration => 'Duración';

  @override
  String get library_infoRate => 'Frecuencia';

  @override
  String get library_infoState => 'Estado';

  @override
  String get library_menuCancelSeparation => 'Cancelar separación';

  @override
  String get library_menuClean => 'Limpiar…';

  @override
  String get library_menuDelete => 'Eliminar…';

  @override
  String get library_menuRevealMac => 'Mostrar en Finder';

  @override
  String get library_menuRevealWindows =>
      'Mostrar en el Explorador de archivos';

  @override
  String get library_menuSeparate => 'Separar de nuevo';

  @override
  String get library_noArtist => 'Sin artista';

  @override
  String library_noMatch(String query) {
    return 'Ningún tema coincide con «$query»';
  }

  @override
  String get library_noticeTitle => 'Aviso';

  @override
  String get library_noticeOk => 'Aceptar';

  @override
  String get library_openInBacking => 'Abrir en Backing track';

  @override
  String get library_playlistIndicatorTooltip =>
      'Ver la importación de la lista';

  @override
  String get library_plCancel => 'Cancelar';

  @override
  String get library_plCancelledTitle =>
      'Cola cancelada: lo ya importado se conserva';

  @override
  String get library_plCap =>
      'Spotify devuelve como máximo 100 temas por lista: puede haber cortado esta. Si faltan temas, impórtalos desde su enlace.';

  @override
  String get library_plChipDoubtful => 'dudoso';

  @override
  String get library_plChipMaybe => 'Puede que ya lo tengas';

  @override
  String library_plChoiceFailed(String title) {
    return 'Falló la búsqueda: $title';
  }

  @override
  String get library_plChoiceNoResults => 'Sin resultados: omitir';

  @override
  String get library_plChoicePending => 'Sin buscar';

  @override
  String get library_plChoicePick => 'Elige un candidato…';

  @override
  String get library_plChoiceSkipped => 'Omitido';

  @override
  String get library_plCloseTooltip => 'La cola sigue en segundo plano';

  @override
  String get library_plConverting => 'Convirtiendo…';

  @override
  String get library_plDefaultName => 'Lista';

  @override
  String get library_plDoneTitle => 'Importación terminada';

  @override
  String library_plDownload(int n) {
    return 'Descargar y procesar ($n)';
  }

  @override
  String get library_plDownloading => 'Descargando…';

  @override
  String library_plDownloadingPercent(String percent) {
    return 'Descargando $percent';
  }

  @override
  String get library_plFailedHeader => 'FALLIDOS';

  @override
  String get library_plIndCancelled => 'Importación cancelada';

  @override
  String get library_plIndFinished => 'Importación terminada';

  @override
  String library_plIndImporting(int n, int total) {
    return 'Importando $n de $total';
  }

  @override
  String get library_plIndLoading => 'Leyendo la lista…';

  @override
  String library_plIndSearching(int n, int total) {
    return 'Buscando $n de $total';
  }

  @override
  String get library_plIndStopped => 'Importación detenida';

  @override
  String library_plInLibrarySuffix(String label) {
    return '$label · En la biblioteca';
  }

  @override
  String get library_plKeepSearching => 'Seguir buscando';

  @override
  String get library_plLatestKept =>
      'yt-dlp ya es la última versión: YouTube ha cambiado algo y hay que esperar a que se corrija. Lo ya importado se conserva.';

  @override
  String library_plMaybeTooltip(String title) {
    return 'Parecido a: $title';
  }

  @override
  String get library_plNothingYet =>
      'Nada se descarga todavía: después podrás revisar los candidatos.';

  @override
  String library_plOpenExisting(String title) {
    return 'Abrir «$title» en la biblioteca';
  }

  @override
  String get library_plQImported => 'Importado';

  @override
  String get library_plQInLibrary => 'En la biblioteca';

  @override
  String get library_plQQueued => 'En cola';

  @override
  String get library_plQSkipped => 'Omitido';

  @override
  String library_plQueueCount(int done, int total) {
    return '$done de $total temas';
  }

  @override
  String get library_plQueueStopped => 'Cola detenida';

  @override
  String get library_plQueueTitle => 'Descargando, importando y separando';

  @override
  String get library_plRateLimitedHint =>
      'No se reintenta sola: reanuda cuando quieras.';

  @override
  String get library_plResume => 'Reanudar';

  @override
  String library_plResumeN(int n) {
    return 'Reanudar ($n)';
  }

  @override
  String library_plRetryFailed(int n) {
    return 'Reintentar fallidos ($n)';
  }

  @override
  String get library_plReviewBanner =>
      'Revisa lo propuesto: nada se descarga hasta que pulses «Descargar y procesar». Los «dudosos» no tienen propuesta: elige uno o se omiten.';

  @override
  String library_plReviewSummary(int proposed, int doubtful, int skipped) {
    return '$proposed con candidato · $doubtful dudosos · $skipped omitidos';
  }

  @override
  String library_plSearch(int n) {
    return 'Buscar en YouTube ($n)';
  }

  @override
  String get library_plSearchingAll => 'Buscando cada tema en YouTube';

  @override
  String library_plSearchingN(int n, int total) {
    return 'Buscando $n de $total';
  }

  @override
  String get library_plSelectAll => 'Marcar todos';

  @override
  String get library_plSelectNone => 'Ninguno';

  @override
  String get library_plSeparatingNote =>
      'Los temas importados se están separando en stems; verás el avance en la Biblioteca.';

  @override
  String get library_plSkipItem => 'Omitir este tema';

  @override
  String get library_plStatFailed => 'Fallidos';

  @override
  String get library_plStatImported => 'Importados';

  @override
  String get library_plStatInLibrary => 'Ya en la biblioteca';

  @override
  String get library_plStatSkipped => 'Omitidos';

  @override
  String library_plSummary(int total, int selected) {
    return '$total temas · $selected marcados';
  }

  @override
  String library_plSummaryInLibrary(int n) {
    return ' · $n ya en la biblioteca';
  }

  @override
  String get library_plUpdateRetry => 'Actualizar y reintentar';

  @override
  String get library_plUpdating => 'Actualizando…';

  @override
  String get library_recordingsNone => 'Este tema aún no tiene tomas grabadas.';

  @override
  String get library_recordingsTitle => 'Grabaciones';

  @override
  String get library_revealButtonMac => 'Mostrar en Finder';

  @override
  String get library_revealButtonWindows =>
      'Mostrar en el Explorador de archivos';

  @override
  String get library_revealTooltipMac => 'Mostrar en Finder';

  @override
  String get library_revealTooltipWindows =>
      'Mostrar en el Explorador de archivos';

  @override
  String get library_save => 'Guardar';

  @override
  String get library_searchClear => 'Borrar búsqueda';

  @override
  String get library_searchHint => 'Buscar tema o artista';

  @override
  String get library_srcAgeRestrictedDetail =>
      'Vídeo con restricción de edad: no se puede descargar sin cuenta.';

  @override
  String get library_srcAgeRestrictedTitle => 'Vídeo con restricción de edad';

  @override
  String get library_srcCancelledTitle => 'Cancelado';

  @override
  String get library_srcChecksumDetail =>
      'La suma SHA-256 del yt-dlp descargado no coincide. No se ha instalado nada.';

  @override
  String get library_srcChecksumTitle => 'Actualización rechazada';

  @override
  String get library_srcExtractorBrokenDetail =>
      'YouTube ha cambiado algo y yt-dlp no sabe leerlo.';

  @override
  String get library_srcExtractorBrokenTitle =>
      'yt-dlp puede estar desactualizado';

  @override
  String library_srcExtractorBrokenTitleVersion(String version) {
    return 'yt-dlp puede estar desactualizado (versión $version)';
  }

  @override
  String get library_srcFfmpegFailedTitle => 'Falló la conversión';

  @override
  String library_srcHelperMissingDetail(String name) {
    return 'No se encuentra «$name» dentro de la app. Reinstala ToneForge.';
  }

  @override
  String get library_srcHelperMissingTitle => 'Falta un componente';

  @override
  String library_srcHttpStatusDetail(int code) {
    return 'El servidor respondió con el código $code.';
  }

  @override
  String get library_srcHttpStatusTitle => 'Respuesta inesperada';

  @override
  String get library_srcLaunchFailedTitle => 'No se pudo lanzar el proceso';

  @override
  String get library_srcNoAudioFormatDetail =>
      'Este vídeo no ofrece audio descargable.';

  @override
  String get library_srcNoAudioFormatTitle => 'Sin audio descargable';

  @override
  String get library_srcNoAudioProducedDetail =>
      'yt-dlp terminó pero no dejó ningún fichero de audio.';

  @override
  String get library_srcNoAudioProducedTitle => 'Sin audio';

  @override
  String get library_srcOfflineDetail =>
      'No se ha podido conectar. Comprueba la red y reintenta.';

  @override
  String get library_srcOfflineTitle => 'Sin conexión';

  @override
  String get library_srcPrivateDetail => 'Este vídeo es privado.';

  @override
  String get library_srcPrivateTitle => 'Vídeo privado';

  @override
  String get library_srcRateLimitedDetail =>
      'YouTube ha limitado las peticiones; espera unos minutos y reintenta.';

  @override
  String get library_srcRateLimitedTitle =>
      'YouTube ha limitado las peticiones';

  @override
  String get library_srcRegionDetail =>
      'Este vídeo no está disponible en tu país.';

  @override
  String get library_srcRegionTitle => 'No disponible en tu región';

  @override
  String get library_srcRemovedDetail =>
      'Este vídeo se ha retirado o ya no está disponible.';

  @override
  String get library_srcRemovedTitle => 'Vídeo no disponible';

  @override
  String get library_spotifyBadResponse =>
      'Spotify ha devuelto una respuesta inesperada';

  @override
  String get library_spotifyMissingCredentials =>
      'Búsqueda en Spotify no disponible: falta la clave (.env)';

  @override
  String get library_spotifyOffline => 'Sin conexión con Spotify';

  @override
  String library_spotifyRateLimited(int seconds) {
    return 'Spotify pide esperar $seconds s';
  }

  @override
  String get library_spotifyRejected => 'Spotify ha rechazado la clave';

  @override
  String get library_srcSpotifyUnreadableDetail =>
      'Pega un enlace de YouTube del tema en su lugar.';

  @override
  String get library_srcSpotifyUnreadableTitle =>
      'No se han podido leer los datos de Spotify';

  @override
  String get library_srcTimedOutDetail =>
      'El servidor tarda demasiado en responder. Reintenta.';

  @override
  String get library_srcTimedOutTitle => 'Tiempo agotado';

  @override
  String get library_srcUnsupportedTitle => 'Enlace no admitido';

  @override
  String get library_srcUpdateFailedTitle => 'No se pudo actualizar yt-dlp';

  @override
  String get library_stateDetailDone => 'Separado';

  @override
  String library_stateDetailFailed(String message) {
    return 'Error: $message';
  }

  @override
  String get library_stateDetailFailedUnknown => 'desconocido';

  @override
  String get library_stateDetailImported => 'Importado';

  @override
  String get library_stateDetailQueued => 'En cola';

  @override
  String get library_stateDetailRunning => 'Separando';

  @override
  String get library_stateDone => 'Separado';

  @override
  String get library_stateFailed => 'Error';

  @override
  String get library_stateFailedUnknown => 'Error desconocido';

  @override
  String get library_stateImported => 'Importado';

  @override
  String get library_stateQueued => 'En cola';

  @override
  String library_stateRunning(String percent) {
    return 'Separando $percent';
  }

  @override
  String get library_stemEmpty => 'vacío';

  @override
  String get library_stemsNone => 'Sin stems todavía.';

  @override
  String get library_stemsTitle => 'Stems';

  @override
  String get library_subtitle => 'Tus temas.';

  @override
  String get library_swapTooltip => 'Intercambiar título y artista';

  @override
  String get library_takeBest => 'Mejor toma';

  @override
  String library_takeBestError(String error) {
    return 'No se pudo marcar la toma como mejor ($error).';
  }

  @override
  String get library_takeDelete => 'Eliminar';

  @override
  String library_takeDeleteConfirm(String label) {
    return 'Eliminar $label';
  }

  @override
  String library_takeDeleteError(String error) {
    return 'No se pudo eliminar la toma ($error).';
  }

  @override
  String get library_takeDeleteMessage =>
      'Se borra su carpeta (audio y vídeo). No se puede deshacer.';

  @override
  String get library_takeDeleteTitle => '¿Eliminar la toma?';

  @override
  String library_takeLabel(int n, String part) {
    return 'Toma $n · $part';
  }

  @override
  String get library_takeNoDuration => '–';

  @override
  String get library_takeNoVideo => 'Sin vídeo';

  @override
  String library_takeNumber(int n) {
    return 'Toma $n';
  }

  @override
  String library_takePunches(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count punches',
      one: '1 punch',
    );
    return '$_temp0';
  }

  @override
  String get library_takesNone => '—';

  @override
  String get library_takeView => 'Ver toma';

  @override
  String get library_takeWithVideo => 'Con vídeo';

  @override
  String get library_title => 'Biblioteca';

  @override
  String library_trashContentsStems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count stems',
      one: '1 stem',
      zero: 'sus stems',
    );
    return '$_temp0';
  }

  @override
  String library_trashContentsTakes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tomas',
      one: '1 toma',
    );
    return '$_temp0';
  }

  @override
  String library_trashContentsVideos(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vídeos',
      one: '1 vídeo',
    );
    return '$_temp0';
  }

  @override
  String get library_trashDelete => 'Eliminar del disco';

  @override
  String library_trashMessageMac(String contents) {
    return 'Se va con el tema: $contents. Si se está separando o está abierto en Backing, se detiene primero.\nEliminar del disco no se puede deshacer. La Papelera conserva la carpeta hasta que la vacíes.';
  }

  @override
  String library_trashMessageWindows(String contents) {
    return 'Se va con el tema: $contents. Si se está separando o está abierto en Backing, se detiene primero.\nEliminar del disco no se puede deshacer. La Papelera de reciclaje conserva la carpeta hasta que la vacíes.';
  }

  @override
  String library_trashTitle(String title) {
    return '¿Eliminar “$title”?';
  }

  @override
  String get library_trashToBinMac => 'Mover a la Papelera';

  @override
  String get library_trashToBinWindows => 'Mover a la Papelera de reciclaje';

  @override
  String get library_viewArtists => 'Artistas';

  @override
  String get library_viewLabel => 'Vista';

  @override
  String get library_viewSongs => 'Temas';

  @override
  String get backingAnchor => '';

  @override
  String backing_analysisFailed(String message) {
    return 'No se pudo analizar: $message';
  }

  @override
  String get backing_analysisMissing =>
      'Sin análisis de acordes ni pulso todavía.';

  @override
  String get backing_analyze => 'Analizar';

  @override
  String get backing_analyzing =>
      'Analizando acordes y pulso… Puedes reproducir mientras tanto.';

  @override
  String get backing_apply => 'Aplicar';

  @override
  String get backing_applyTooltip =>
      'Guarda las secciones. Las pistas de guitarra se rehacen, en segundo plano, solo si cambian los solos';

  @override
  String backing_barLabel(int number) {
    return 'c. $number';
  }

  @override
  String backing_bpm(int bpm) {
    return '$bpm BPM';
  }

  @override
  String get backing_capo => 'Capo virtual';

  @override
  String backing_capoFret(int n) {
    return 'Traste $n';
  }

  @override
  String get backing_capoNone => 'Sin capo';

  @override
  String backing_capoShown(int fret) {
    return 'Capo $fret';
  }

  @override
  String backing_cents(int n) {
    return '$n cents';
  }

  @override
  String get backing_channelNameField => 'Nombre';

  @override
  String get backing_channelRenameMenu => 'Cambiar nombre…';

  @override
  String get backing_channelRenameTooltip =>
      'Doble clic para cambiar el nombre';

  @override
  String get backing_chooserEmpty =>
      'Aún no hay temas separados. Importa uno y sepáralo en la biblioteca.';

  @override
  String get backing_chooserPick => 'Elige un tema';

  @override
  String get backing_chordDiagramA11y => 'Diagrama del acorde';

  @override
  String get backing_chordMajor => 'mayor';

  @override
  String get backing_chordNone => 'N (sin acorde)';

  @override
  String get backing_chordRemoveOverride => 'Quitar corrección';

  @override
  String get backing_chords => 'Acordes';

  @override
  String get backing_chordsAfterAnalysis =>
      'Los acordes aparecerán al terminar el análisis.';

  @override
  String get backing_chordSheetTitle => 'Acorde';

  @override
  String get backing_chordSplit => 'Partir aquí';

  @override
  String get backing_chordSplitTooltip =>
      'Parte el tramo en el pulso más cercano al cursor de reproducción';

  @override
  String backing_clearOverrides(int count) {
    return 'Quitar todas ($count)';
  }

  @override
  String get backing_clearOverridesTooltip =>
      'Quita todas las correcciones de acordes de este tema';

  @override
  String get backing_collapse => 'Plegar';

  @override
  String get backing_collapseA11y => 'Plegar acordes';

  @override
  String backing_dbValue(double value) {
    final intl.NumberFormat valueNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String valueString = valueNumberFormat.format(value);

    return '$valueString dB';
  }

  @override
  String get backing_discard => 'Descartar';

  @override
  String get backing_discardTooltip => 'Vuelve a las secciones guardadas';

  @override
  String get backing_dragHintMac =>
      'Clic: saltar · arrastrar: bucle (⌥ = compases)';

  @override
  String get backing_dragHintWin =>
      'Clic: saltar · arrastrar: bucle (Alt = compases)';

  @override
  String get backing_editChords => 'Editar acordes';

  @override
  String get backing_editModeHint =>
      'Modo edición: clic en un acorde para cambiarlo o partirlo. No se marcan bucles.';

  @override
  String backing_errorLoadStems(String error) {
    return 'No se pudieron cargar los stems ($error).';
  }

  @override
  String backing_errorPlay(String error) {
    return 'No se pudo reproducir ($error).';
  }

  @override
  String backing_errorSaveGuitarNames(String error) {
    return 'No se pudieron guardar los nombres: $error';
  }

  @override
  String backing_errorSaveGuitarOptions(String error) {
    return 'No se pudieron guardar las opciones: $error';
  }

  @override
  String backing_errorSaveSections(String error) {
    return 'No se pudieron guardar las secciones: $error';
  }

  @override
  String backing_errorSaveStudy(String error) {
    return 'No se pudo guardar el estudio: $error';
  }

  @override
  String get backing_expand => 'Expandir';

  @override
  String get backing_expandA11y => 'Expandir acordes';

  @override
  String get backing_faderA11y => 'Volumen';

  @override
  String get backing_fineTune => 'Afinación fina';

  @override
  String backing_fretLabel(int base) {
    return '${base}fr';
  }

  @override
  String get backing_goToLibrary => 'Ir a la biblioteca';

  @override
  String get backing_guitarsProcessing => 'Procesando guitarras…';

  @override
  String get backing_handleEndA11y => 'Borde de fin';

  @override
  String get backing_handleStartA11y => 'Borde de inicio';

  @override
  String get backing_key => 'Tonalidad:';

  @override
  String get backing_keyBackToDetected => 'Volver a la detectada';

  @override
  String get backing_keyCorrected => '(corregida)';

  @override
  String backing_keyMajor(String note) {
    return '$note mayor';
  }

  @override
  String backing_keyMinor(String note) {
    return '$note menor';
  }

  @override
  String backing_keyNote(String tonic) {
    String _temp0 = intl.Intl.selectLogic(tonic, {
      'C': 'Do',
      'Cs': 'Do#',
      'D': 'Re',
      'Ds': 'Re#',
      'E': 'Mi',
      'F': 'Fa',
      'Fs': 'Fa#',
      'G': 'Sol',
      'Gs': 'Sol#',
      'A': 'La',
      'As': 'La#',
      'B': 'Si',
      'other': '$tonic',
    });
    return '$_temp0';
  }

  @override
  String get backing_loopClearA11y => 'Quitar bucle';

  @override
  String get backing_loopEnd => 'Fin';

  @override
  String get backing_loopEndTooltip =>
      'Marca el final del bucle en la posición actual';

  @override
  String get backing_loopFree => 'libre';

  @override
  String backing_loopLabel(String name, String from, String to) {
    return 'Bucle: $name · $from–$to';
  }

  @override
  String get backing_loopNameBars => 'compases';

  @override
  String get backing_loopNameChords => 'acordes';

  @override
  String backing_loopStartButton(String time) {
    return 'Inicio $time';
  }

  @override
  String get backing_loopStartTooltip =>
      'Marca el inicio del bucle en la posición actual';

  @override
  String get backing_markSection => 'Marcar sección';

  @override
  String get backing_markSectionTooltip => 'Marca el bucle como una sección';

  @override
  String get backing_markSolo => 'Marcar como solo';

  @override
  String get backing_markSoloTooltip =>
      'Marca el bucle como un solo: sus guitarras se separan al aplicar';

  @override
  String get backing_master => 'Master';

  @override
  String get backing_menuDeleteSection => 'Eliminar sección';

  @override
  String get backing_menuMarkSolo => 'Marcar como solo';

  @override
  String get backing_menuRenameAdjust => 'Renombrar y ajustar…';

  @override
  String get backing_menuUnmarkSolo => 'Quitar marca de solo';

  @override
  String get backing_metronome => 'Metrónomo';

  @override
  String get backing_mixer => 'Mezclador';

  @override
  String backing_mixerOutput(String device) {
    return 'Salida: $device';
  }

  @override
  String backing_muteA11y(String name) {
    return 'Silenciar $name';
  }

  @override
  String get backing_muted => 'Silenciado';

  @override
  String get backing_muteLetter => 'M';

  @override
  String backing_nextChord(String name) {
    return 'Siguiente: $name';
  }

  @override
  String get backing_noChordDiagramA11y => 'Sin diagrama';

  @override
  String get backing_noChords => 'Sin acordes detectados.';

  @override
  String get backing_noGrid => 'Sin rejilla de compases todavía.';

  @override
  String get backing_notSeparatedBody =>
      'Backing track necesita los stems. Sepáralo desde la biblioteca y vuelve.';

  @override
  String get backing_notSeparatedTitle => 'Este tema aún no está separado';

  @override
  String get backing_pause => 'Pausar';

  @override
  String get backing_play => 'Reproducir';

  @override
  String get backing_positionA11y => 'Posición';

  @override
  String backing_positionValueA11y(String time, String duration) {
    return '$time de $duration';
  }

  @override
  String get backing_retry => 'Reintentar';

  @override
  String backing_sectionA11y(String kind, String name, String from, String to) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'solo': 'Solo',
      'other': 'Sección',
    });
    return '$_temp0 $name, $from a $to';
  }

  @override
  String get backing_sectionA11yHint =>
      'Clic para editarla; mantener pulsado para repetirla en bucle';

  @override
  String backing_sectionBoxTooltip(
    String name,
    String solo,
    String from,
    String to,
  ) {
    String _temp0 = intl.Intl.selectLogic(solo, {
      'yes': ' (solo)',
      'other': '',
    });
    return '$name$_temp0 · $from–$to · clic: editar, mantener: bucle';
  }

  @override
  String get backing_sectionColor => 'Color';

  @override
  String backing_sectionColorN(int n) {
    return 'Color $n';
  }

  @override
  String get backing_sectionDelete => 'Eliminar';

  @override
  String get backing_sectionDone => 'Hecho';

  @override
  String get backing_sectionEnd => 'Fin';

  @override
  String get backing_sectionListen => 'Escuchar en bucle';

  @override
  String get backing_sectionName => 'Nombre';

  @override
  String backing_sectionNudgeA11y(String edge, String direction) {
    String _temp0 = intl.Intl.selectLogic(edge, {
      'start': 'Inicio',
      'other': 'Fin',
    });
    String _temp1 = intl.Intl.selectLogic(direction, {
      'after': 'después',
      'other': 'antes',
    });
    return '$_temp0 $_temp1';
  }

  @override
  String get backing_sectionNudgeHintMac =>
      '◀ ▶ mueven por acorde · ⌥ por compás';

  @override
  String get backing_sectionNudgeHintWin =>
      '◀ ▶ mueven por acorde · Alt por compás';

  @override
  String get backing_sectionSheetSection => 'Sección';

  @override
  String get backing_sectionSheetSolo => 'Solo';

  @override
  String get backing_sectionSolo => 'Solo';

  @override
  String get backing_sectionSoloOrange => 'Los solos van en naranja';

  @override
  String get backing_sectionStart => 'Inicio';

  @override
  String get backing_sectionSuggestBridge => 'Puente';

  @override
  String get backing_sectionSuggestChorus => 'Estribillo';

  @override
  String get backing_sectionSuggestEnd => 'Final';

  @override
  String get backing_sectionSuggestIntro => 'Intro';

  @override
  String get backing_sectionSuggestVerse => 'Estrofa';

  @override
  String backing_soloA11y(String name) {
    return 'Solo $name';
  }

  @override
  String get backing_soloLetter => 'S';

  @override
  String get backing_stemBass => 'Bajo';

  @override
  String get backing_stemDrums => 'Batería';

  @override
  String get backing_stemGuitar => 'Guitarra';

  @override
  String get backing_stemOther => 'Resto';

  @override
  String get backing_stemPiano => 'Piano';

  @override
  String get backing_stemVocals => 'Voz';

  @override
  String get backing_stereoSplit => 'Guitarras en L y R';

  @override
  String get backing_stereoSplitTooltip =>
      'L = canal izquierdo, R = canal derecho de la pista de guitarras';

  @override
  String get backing_tabButton => 'Tablatura';

  @override
  String get backing_tabButtonTooltip => 'Abrir la tablatura de este tema';

  @override
  String get backing_tempo => 'Tempo';

  @override
  String get backing_tempoDetected => 'Tempo detectado:';

  @override
  String get backing_title => 'Backing track';

  @override
  String get backing_transpose => 'Transponer';

  @override
  String get backing_transposeZero => '0 semitonos';

  @override
  String backing_unmuteA11y(String name) {
    return 'Activar $name';
  }

  @override
  String get backing_withoutGuitars => 'Sin guitarras';

  @override
  String get tabAnchor => '';

  @override
  String get tab_a11yCloseNotice => 'Cerrar aviso';

  @override
  String get tab_a11yLengthenNote => 'Alargar nota';

  @override
  String tab_a11yMute(String track) {
    return 'Silenciar $track';
  }

  @override
  String get tab_a11yPause => 'Pausar';

  @override
  String get tab_a11yPlay => 'Reproducir';

  @override
  String get tab_a11yRewind => 'Volver al inicio';

  @override
  String get tab_a11yShortenNote => 'Acortar nota';

  @override
  String tab_a11ySolo(String track) {
    return 'Solo $track';
  }

  @override
  String tab_a11yUnmute(String track) {
    return 'Activar $track';
  }

  @override
  String get tab_addNote => 'Añadir nota';

  @override
  String get tab_chooserEmpty =>
      'Aún no hay temas separados. Importa uno y sepáralo en la biblioteca.';

  @override
  String get tab_chooserPick => 'Elige un tema';

  @override
  String get tab_choosingAutomatic => 'Transcribir automáticamente';

  @override
  String get tab_choosingBody =>
      'Songsterr trae la tablatura hecha por la comunidad; la transcripción automática sale del audio.';

  @override
  String get tab_choosingSongsterr => 'Buscar en Songsterr';

  @override
  String get tab_choosingTitle => 'Elige la fuente de la tablatura';

  @override
  String get tab_confirmAutoAction => 'Pasar a automática';

  @override
  String get tab_confirmAutoBody =>
      'Se quitan las pistas de Songsterr y sus ediciones; las demás se transcriben del audio.';

  @override
  String get tab_confirmAutoCancel => 'Cancelar';

  @override
  String get tab_confirmAutoTitle => '¿Pasar a transcripción automática?';

  @override
  String get tab_delete => 'Borrar';

  @override
  String get tab_drumKeysHint =>
      'B bombo · C caja · H charles · T tom · P platos';

  @override
  String get tab_editFretRange => 'El traste saldría de 0–24.';

  @override
  String get tab_editInvalidDuration => 'Esa duración no cabe.';

  @override
  String get tab_editInvalidPosition =>
      'Esa posición no está en la rejilla de la pista.';

  @override
  String get tab_editNoOtherString => 'No hay otra cuerda en esa dirección.';

  @override
  String get tab_editNotes => 'Editar notas';

  @override
  String get tab_editNothingSelected => 'No hay nada seleccionado.';

  @override
  String get tab_editNoTieOrigin =>
      'No hay una nota anterior igual en esa cuerda a la que ligarla.';

  @override
  String get tab_editStringOccupied =>
      'Ya hay una nota en esa cuerda en ese punto.';

  @override
  String get tab_editWrongKind => 'Esa edición no vale para esta pista.';

  @override
  String get tab_emptyBody =>
      'Este tema no tiene stems de guitarra, bajo o batería con audio.';

  @override
  String get tab_emptyTitle => 'No hay pistas que transcribir';

  @override
  String get tab_exportGuitarPro => 'Exportar a Guitar Pro';

  @override
  String get tab_failedTitle => 'No se pudo transcribir';

  @override
  String tab_flashExportFailed(String error) {
    return 'No se pudo exportar: $error';
  }

  @override
  String get tab_flashNoHits => 'No hay golpes seleccionados.';

  @override
  String get tab_flashNoNote => 'No hay ninguna nota seleccionada.';

  @override
  String get tab_flashNoSoundfont =>
      'Falta el soundfont de alphaTab en la app.';

  @override
  String tab_flashRetuned(int n, String dropped) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n notas se movieron una octava',
      one: '1 nota se movió una octava',
    );
    return '$_temp0 y $dropped se quitaron por no caber en la afinación.';
  }

  @override
  String tab_flashSaveFailed(String error) {
    return 'No se pudo guardar la tablatura: $error';
  }

  @override
  String tab_flashSaved(String file) {
    return 'Guardado $file.';
  }

  @override
  String tab_flashSynthFailed(String error) {
    return 'No se pudo sintetizar la pista: $error';
  }

  @override
  String get tab_footerAutomatic =>
      'Transcripción automática · revisa y corrige si hace falta';

  @override
  String get tab_footerSongsterr =>
      'Tablatura de Songsterr · revisa y corrige si hace falta';

  @override
  String tab_headerSummary(String bar, int bpm) {
    return '$bar · $bpm BPM';
  }

  @override
  String get tab_issueFormatChanged => 'Songsterr ha cambiado su formato.';

  @override
  String tab_issueHttp(int code) {
    return 'Songsterr respondió con el error $code.';
  }

  @override
  String get tab_issueInvalidLink => 'Ese enlace no es de Songsterr.';

  @override
  String get tab_issueNoResults => 'No está en Songsterr.';

  @override
  String get tab_issueOffline =>
      'No se pudo conectar con Songsterr. Comprueba la conexión.';

  @override
  String get tab_issueRateLimited =>
      'Songsterr está limitando las peticiones. Espera un poco y vuelve a intentarlo.';

  @override
  String get tab_keysHintMac =>
      'Dígitos: traste · ↑ ↓: cuerda · ← →: mover · +/−: duración · ⌘Z deshacer';

  @override
  String get tab_keysHintWin =>
      'Dígitos: traste · ↑ ↓: cuerda · ← →: mover · +/−: duración · Ctrl+Z deshacer';

  @override
  String get tab_listenLabel => 'Oír';

  @override
  String get tab_listenMixed => 'Mixto';

  @override
  String get tab_listenStems => 'Stems';

  @override
  String get tab_listenTrack => 'Oír transcripción';

  @override
  String get tab_listenTranscription => 'Transcripción';

  @override
  String get tab_loop => 'Bucle';

  @override
  String tab_loopActive(String name, String from, String to) {
    return 'Bucle: $name · $from–$to';
  }

  @override
  String tab_loopBar(int n) {
    return 'Compás $n';
  }

  @override
  String tab_loopBarName(int n) {
    return 'compás $n';
  }

  @override
  String get tab_loopFree => 'libre';

  @override
  String get tab_loopNone => 'Sin bucle';

  @override
  String get tab_loopSelection => 'Selección';

  @override
  String get tab_metronome => 'Metrónomo';

  @override
  String tab_noticeAnd(String a, String b) {
    return '$a y $b';
  }

  @override
  String tab_noticeDropped(String dropped) {
    return '$dropped se quitaron por no caber en las cuerdas';
  }

  @override
  String tab_noticeRedone(String tracks) {
    return 'Se han rehecho: $tracks. Su audio cambió, así que se perdieron las ediciones de esas pistas.';
  }

  @override
  String tab_noticeShifted(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other:
          '$n notas fuera del registro de la afinación se subieron o bajaron una octava',
      one: '1 nota fuera del registro de la afinación se subió o bajó una octava',
    );
    return '$_temp0';
  }

  @override
  String tab_noticeTranscription(String parts) {
    return 'Transcripción: $parts.';
  }

  @override
  String get tab_pieceCrash => 'platos';

  @override
  String get tab_pieceHiHat => 'charles';

  @override
  String get tab_pieceKick => 'bombo';

  @override
  String get tab_pieceOpenHiHat => 'charles abierto';

  @override
  String get tab_pieceSnare => 'caja';

  @override
  String get tab_pieceTom => 'tom';

  @override
  String get tab_redo => 'Rehacer';

  @override
  String tab_selectionDrums(String place, String pieces) {
    return '$place · $pieces';
  }

  @override
  String get tab_selectionNoHits => 'sin golpes';

  @override
  String tab_selectionNote(String place, int string, int fret) {
    return '$place · cuerda $string, traste $fret';
  }

  @override
  String tab_selectionNoNote(String place, int string) {
    return '$place · cuerda $string, sin nota';
  }

  @override
  String tab_selectionPlace(int bar, int beat) {
    return 'Compás $bar, pulso $beat';
  }

  @override
  String get tab_sheetAccept => 'Aceptar';

  @override
  String get tab_sheetAllAutomatic => 'Todo automático';

  @override
  String get tab_sheetAutomatic => 'Transcribir automáticamente';

  @override
  String get tab_sheetBack => 'Volver';

  @override
  String get tab_sheetBackShort => 'Atrás';

  @override
  String get tab_sheetCancel => 'Cancelar';

  @override
  String tab_sheetChoiceLabel(String name, int percent) {
    return '$name ($percent %)';
  }

  @override
  String get tab_sheetClose => 'Cerrar';

  @override
  String get tab_sheetConfidenceUnmeasured => 'sin medir';

  @override
  String tab_sheetExtraTracks(String names) {
    return 'Pistas extra, sin stem: $names. Entran en la tablatura y en el .gp y solo suenan con «Oír transcripción».';
  }

  @override
  String get tab_sheetLinkHint => 'O pega un enlace de Songsterr';

  @override
  String get tab_sheetNoSolos =>
      'Transcripción automática (el tema no tiene secciones de solo)';

  @override
  String get tab_sheetOtherResults => 'Otros resultados';

  @override
  String get tab_sheetPairingHelp =>
      'Qué pista de Songsterr va con cada stem. La confianza es el parecido medido con el audio.';

  @override
  String get tab_sheetPickAutomatic => 'Transcripción automática';

  @override
  String get tab_sheetPreview => 'Vista previa';

  @override
  String get tab_sheetReadingTracks => 'Leyendo las pistas…';

  @override
  String get tab_sheetRetry => 'Reintentar';

  @override
  String tab_sheetSearch(String query) {
    return 'Búsqueda: $query';
  }

  @override
  String get tab_sheetSearching => 'Buscando en Songsterr…';

  @override
  String get tab_sheetSoloNone => 'Ninguna';

  @override
  String tab_sheetSoloRow(int n, String time) {
    return 'Solo $n ($time)';
  }

  @override
  String get tab_sheetSuggestAuto =>
      'Puedes transcribir el tema automáticamente.';

  @override
  String get tab_sheetTitle => 'Tablatura de Songsterr';

  @override
  String get tab_sheetUseLink => 'Usar enlace';

  @override
  String get tab_sheetUseThis => 'Usar esta';

  @override
  String get tab_sheetWorkingDownload => 'Descargando pistas de Songsterr…';

  @override
  String get tab_sheetWorkingRead => 'Leyendo Songsterr…';

  @override
  String get tab_sourceAutomatic => 'Transcripción automática';

  @override
  String get tab_sourceChangePairing => 'Cambiar emparejamiento…';

  @override
  String tab_sourceMenu(String source) {
    return 'Fuente: $source';
  }

  @override
  String get tab_sourceNone => 'Sin elegir';

  @override
  String get tab_sourceSongsterr => 'Songsterr';

  @override
  String get tab_sourceSongsterrSearch => 'Buscar en Songsterr…';

  @override
  String get tab_synthFailedSoundfont => 'Falta el soundfont en la app';

  @override
  String tab_synthProgress(int done, int total) {
    return 'Sintetizando $done/$total…';
  }

  @override
  String get tab_synthRendering => 'Sintetizando…';

  @override
  String get tab_tempo => 'Tempo';

  @override
  String get tab_title => 'Tablatura';

  @override
  String get tab_trackMuteLetter => 'M';

  @override
  String get tab_trackSoloLetter => 'S';

  @override
  String get tab_tuning => 'Afinación';

  @override
  String get tab_tuningCustom => 'Personalizada';

  @override
  String get tab_tuningDropD => 'Drop D';

  @override
  String get tab_tuningHalfDown => 'Medio tono abajo';

  @override
  String get tab_tuningStandard => 'Estándar';

  @override
  String get tab_tuningWholeDown => 'Un tono abajo';

  @override
  String get tab_undo => 'Deshacer';

  @override
  String get tab_waitingAction => 'Analizar';

  @override
  String get tab_waitingBody =>
      'La tablatura necesita los compases y pulsos del análisis. Puedes lanzarlo desde Backing track.';

  @override
  String get tab_waitingTitle => 'Esperando el análisis del tema';

  @override
  String get tab_webError => 'No se pudo mostrar la tablatura.';

  @override
  String get tab_workingBody =>
      'La primera vez tarda un poco. Lo hecho se guarda pista a pista.';

  @override
  String get tab_workingTitle => 'Transcribiendo…';

  @override
  String get recordAnchor => '';

  @override
  String get record_addPart => 'Añadir parte';

  @override
  String get record_addPartAdd => 'Añadir';

  @override
  String get record_addPartName => 'Nombre de la parte';

  @override
  String get record_addPartNone => 'Ninguna (parte añadida)';

  @override
  String get record_addPartReplaces => 'Guitarra que sustituye';

  @override
  String get record_addPartTitle => 'Añadir parte';

  @override
  String get record_blockMarkPunch =>
      'Marca la entrada y la salida del punch-in en la línea de tiempo.';

  @override
  String get record_blockPickPart => 'Elige una parte.';

  @override
  String get record_blockPickTake =>
      'Elige la toma sobre la que hacer el punch-in.';

  @override
  String record_cameraAudioOnly(String message) {
    return '$message Se grabará solo el audio.';
  }

  @override
  String get record_cameraDenied =>
      'Sin permiso de cámara: se grabará solo el audio. Concédelo en Ajustes del Sistema > Privacidad > Cámara.';

  @override
  String get record_cameraMissing =>
      'La cámara elegida en Ajustes no está conectada.';

  @override
  String get record_cameraNone => 'No hay ninguna cámara conectada.';

  @override
  String record_cameraOpenFailed(String error) {
    return 'No se pudo abrir la cámara ($error).';
  }

  @override
  String get record_cameraUnplugged =>
      'Se desconectó la cámara: se grabará solo el audio.';

  @override
  String get record_cancel => 'Cancelar';

  @override
  String get record_chooserEmpty =>
      'Aún no hay temas separados. Importa uno y sepáralo en la biblioteca.';

  @override
  String get record_chooserPick => 'Elige un tema';

  @override
  String get record_countIn => 'Cuenta de 1 compás';

  @override
  String get record_deleteBody =>
      'Se borra su carpeta (audio y vídeo). No se puede deshacer.';

  @override
  String get record_deleteConfirm => 'Borrar toma';

  @override
  String get record_deleteTitle => '¿Borrar la toma?';

  @override
  String get record_durationHelpAuto =>
      'Para sola al acabar la sección más el margen';

  @override
  String get record_durationHelpTheme => 'Duración del tema';

  @override
  String record_errDelete(String error) {
    return 'No se pudo borrar la toma ($error).';
  }

  @override
  String get record_errDeviceClosed => 'El dispositivo no está abierto.';

  @override
  String record_errPriorTakes(String error) {
    return 'No se pudieron cargar tus tomas anteriores ($error).';
  }

  @override
  String get record_errPunchTake => 'No se encontró la toma del punch.';

  @override
  String get record_errSave => 'No se pudo guardar la toma.';

  @override
  String get record_errStart => 'No se pudo empezar a grabar.';

  @override
  String record_errStems(String error) {
    return 'No se pudieron cargar los stems ($error).';
  }

  @override
  String record_errTake(String error) {
    return 'No se pudo grabar la toma ($error).';
  }

  @override
  String get record_faderA11y => 'Volumen';

  @override
  String get record_goLibrary => 'Ir a la biblioteca';

  @override
  String get record_goMontage => 'Ir al montaje';

  @override
  String get record_goMontageHelp => 'Monta las mejores tomas en un vídeo';

  @override
  String get record_headerMulti => 'Multitoma';

  @override
  String get record_inputLevelA11y => 'Nivel de la entrada de guitarra';

  @override
  String get record_inputWord => 'Entrada';

  @override
  String get record_master => 'Master';

  @override
  String get record_menuBest => 'Marcar como mejor';

  @override
  String get record_menuDelete => 'Borrar…';

  @override
  String get record_menuOffset => 'Ajustar desfase…';

  @override
  String get record_menuPunch => 'Punch-in';

  @override
  String get record_mixerExpand => 'Expandir';

  @override
  String get record_mixerExpandA11y => 'Expandir el mezclador';

  @override
  String get record_mixerFold => 'Plegar';

  @override
  String get record_mixerFoldA11y => 'Plegar el mezclador';

  @override
  String record_mixerOutput(String device) {
    return 'Salida: $device';
  }

  @override
  String get record_mixerTitle => 'Mezclador';

  @override
  String get record_mixer_muteShort => 'M';

  @override
  String get record_mixer_soloShort => 'S';

  @override
  String record_muteA11y(String name) {
    return 'Silenciar $name';
  }

  @override
  String get record_muted => 'Silenciado';

  @override
  String get record_notSeparatedBody =>
      'Grabar necesita los stems. Sepáralo desde la biblioteca y vuelve.';

  @override
  String get record_notSeparatedTitle => 'Este tema aún no está separado';

  @override
  String get record_noticeNoFrames =>
      'No llegaron fotogramas de la cámara: la toma es solo de audio.';

  @override
  String get record_noticeStopped =>
      'La toma se detuvo y se guardó lo grabado.';

  @override
  String get record_offsetDiscard => 'Descartar toma';

  @override
  String record_offsetFrameNote(double ms) {
    final intl.NumberFormat msNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String msString = msNumberFormat.format(ms);

    return 'Fotograma = $msString ms';
  }

  @override
  String get record_offsetHelp =>
      'Dale al play y mueve el desfase hasta que imagen y sonido coincidan (un golpe seco en las cuerdas ayuda). Positivo = la imagen llega tarde.';

  @override
  String record_offsetLoadError(String error) {
    return 'No se pudo abrir la toma ($error).';
  }

  @override
  String record_offsetMakeDefault(String camera) {
    return 'Guardar como desfase por defecto de esta cámara ($camera)';
  }

  @override
  String get record_offsetMinusFrame => '−1 fotograma';

  @override
  String get record_offsetMinusMs => '−1 ms';

  @override
  String get record_offsetMsA11y => 'Desfase en milisegundos';

  @override
  String get record_offsetPlayPause => 'Reproducir / pausa';

  @override
  String get record_offsetPlusFrame => '+1 fotograma';

  @override
  String get record_offsetPlusMs => '+1 ms';

  @override
  String get record_offsetRestart => 'Al principio';

  @override
  String get record_offsetSave => 'Guardar';

  @override
  String get record_offsetSaveTake => 'Guardar toma';

  @override
  String get record_offsetTitle => 'Ajustar desfase';

  @override
  String get record_offsetUnit => 'ms';

  @override
  String get record_offsetUnset => 'Desfase de la cámara: sin ajustar';

  @override
  String record_offsetValue(String ms) {
    return 'Desfase de la cámara: $ms ms';
  }

  @override
  String get record_partAdded => 'Parte añadida';

  @override
  String record_partReplaces(String guitar) {
    return 'Sustituye: $guitar';
  }

  @override
  String get record_parts => 'Partes';

  @override
  String get record_partsHelp =>
      'En cada toma suena el backing sin esa parte y con tus tomas anteriores.';

  @override
  String get record_preRoll => 'Margen';

  @override
  String get record_preRoll0 => 'Sin margen';

  @override
  String get record_preRoll1 => '1 compás';

  @override
  String get record_preRoll2 => '2 compases';

  @override
  String get record_previewNoVideo => 'Sin vídeo: se grabará solo el audio';

  @override
  String record_previewSimulated(String camera) {
    return 'Vista previa de la cámara · $camera (simulada)';
  }

  @override
  String get record_previewSimulatedName => 'simulada';

  @override
  String get record_punchEntryA11y => 'Entrada del punch-in';

  @override
  String get record_punchExitA11y => 'Salida del punch-in';

  @override
  String get record_punchHelp_mac =>
      'Haz clic para marcar la entrada y después la salida; arrastra las marcas para moverlas (⌥ = libre, sin imán al compás).';

  @override
  String get record_punchHelp_win =>
      'Haz clic para marcar la entrada y después la salida; arrastra las marcas para moverlas (Alt = libre, sin imán al compás).';

  @override
  String record_punchSummary(String entry, String exit) {
    return 'Entrada $entry · Salida $exit';
  }

  @override
  String get record_punchTitle => 'Punch-in';

  @override
  String get record_punchToggle => 'Punch-in';

  @override
  String get record_punchToggleHelp => 'Vuelve a grabar un tramo de una toma';

  @override
  String get record_recPrefix => 'REC · ';

  @override
  String get record_rotate => 'Rotar';

  @override
  String record_rotateA11y(int degrees) {
    return 'Rotar cámara, ahora $degrees grados';
  }

  @override
  String record_rotateDegrees(int degrees) {
    return 'Rotar · $degrees°';
  }

  @override
  String get record_rotateHelp =>
      'Gira la imagen de esta cámara 90° en sentido horario (no se recodifica; se aplica al ver y montar)';

  @override
  String record_soloA11y(String name) {
    return 'Solo $name';
  }

  @override
  String get record_start => 'Grabar';

  @override
  String get record_startAt => 'Empezar en';

  @override
  String get record_startBeginning => 'Principio';

  @override
  String get record_statusDone => 'Hecha';

  @override
  String get record_statusPending => 'Pendiente';

  @override
  String get record_statusRecording => 'Grabando';

  @override
  String get record_stemBass => 'Bajo';

  @override
  String get record_stemDrums => 'Batería';

  @override
  String get record_stemGuitar => 'Guitarra';

  @override
  String get record_stemOther => 'Resto';

  @override
  String get record_stemPiano => 'Piano';

  @override
  String get record_stemVocals => 'Voz';

  @override
  String get record_stop => 'Parar';

  @override
  String get record_stopA11y => 'Parar la grabación';

  @override
  String record_take(int n) {
    return 'Toma $n';
  }

  @override
  String record_takeA11y(int n) {
    return 'Toma $n';
  }

  @override
  String record_takeA11yBest(int n) {
    return 'Toma $n, mejor';
  }

  @override
  String record_takeBest(int n) {
    return 'Toma $n · mejor';
  }

  @override
  String record_takePill(int n, String part) {
    return 'Toma $n · $part';
  }

  @override
  String get record_title => 'Grabar';

  @override
  String get record_uncalibrated =>
      'Sin calibrar: la toma puede ir desfasada decenas de ms; se corregirá al calibrar.';

  @override
  String record_unmuteA11y(String name) {
    return 'Activar $name';
  }

  @override
  String get record_viewTake => 'Ver toma';

  @override
  String record_viewTakeA11y(int n) {
    return 'Ver toma $n';
  }

  @override
  String record_viewerTitle(int n, String part) {
    return 'Toma $n · $part';
  }

  @override
  String get record_yourGuitar => 'Tu guitarra';

  @override
  String get takeview_backing => 'Backing';

  @override
  String get takeview_backingMuteHelp => 'Silenciar el backing';

  @override
  String get takeview_backingMuted => 'Backing mudo';

  @override
  String get takeview_backingUnmuteHelp => 'Oír el backing';

  @override
  String get takeview_bestChip => '★ mejor';

  @override
  String get takeview_close => 'Cerrar';

  @override
  String get takeview_delete => 'Eliminar…';

  @override
  String get takeview_deleteBody =>
      'Se borra su carpeta (audio y vídeo). No se puede deshacer.';

  @override
  String get takeview_deleteConfirm => 'Eliminar toma';

  @override
  String get takeview_deleteTitle => '¿Eliminar la toma?';

  @override
  String takeview_errInnerAudio(String file) {
    return 'no se pudo leer el audio $file';
  }

  @override
  String get takeview_errInnerNoAudio => 'la toma no tiene audio procesado';

  @override
  String get takeview_errNoAudio => 'Esta toma no tiene audio que reproducir.';

  @override
  String takeview_errPrepare(String error) {
    return 'No se pudo preparar la toma ($error).';
  }

  @override
  String get takeview_markBest => 'Marcar como mejor';

  @override
  String get takeview_noVideo => 'Sin vídeo: solo audio';

  @override
  String get takeview_pause => 'Pausa';

  @override
  String get takeview_play => 'Reproducir';

  @override
  String get takeview_position => 'Posición';

  @override
  String get record_block_busy =>
      'Hay una calibración o una grabación en marcha.';

  @override
  String get record_block_invalidChannels =>
      'Los canales elegidos se repiten: revisa Ajustes · Audio.';

  @override
  String get record_block_inputDisconnected =>
      'El dispositivo de entrada no está conectado.';

  @override
  String get record_block_loop => 'Solo se graba sin bucle: quita el bucle.';

  @override
  String get record_block_noGuitarInput =>
      'Asigna la entrada de guitarra en Ajustes · Audio.';

  @override
  String get record_block_noInputDevice =>
      'Elige un dispositivo de entrada en Ajustes · Audio.';

  @override
  String get record_block_noPart => 'Elige una parte.';

  @override
  String get record_block_outputDisconnected =>
      'El dispositivo de salida no está conectado.';

  @override
  String get record_block_punchNoMarks =>
      'Marca la entrada y la salida del punch-in en la línea de tiempo.';

  @override
  String get record_block_punchNoTake =>
      'Elige la toma sobre la que hacer el punch-in.';

  @override
  String record_block_rateMismatch(num deviceHz, num workingHz) {
    final intl.NumberFormat deviceHzNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String deviceHzString = deviceHzNumberFormat.format(deviceHz);
    final intl.NumberFormat workingHzNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String workingHzString = workingHzNumberFormat.format(workingHz);

    return 'El dispositivo está a $deviceHzString kHz y la frecuencia de trabajo es $workingHzString kHz';
  }

  @override
  String record_block_sessionUnavailable(String detail) {
    return '$detail';
  }

  @override
  String record_block_speed(num rate) {
    return 'Solo se graba a velocidad 100 %: pon el tempo al 100 %.';
  }

  @override
  String get settingsAudioAnchor => '';

  @override
  String settings_audio_backingChoice(String l, String r) {
    return 'Salidas $l y $r · estéreo';
  }

  @override
  String get settings_audio_backingOut => 'Salida del backing';

  @override
  String get settings_audio_block_busy =>
      'Hay una calibración o una grabación en marcha.';

  @override
  String get settings_audio_block_invalidChannels =>
      'Los canales elegidos se repiten: revisa Ajustes · Audio.';

  @override
  String get settings_audio_block_inputDisconnected =>
      'El dispositivo de entrada no está conectado.';

  @override
  String get settings_audio_block_loop =>
      'Solo se graba sin bucle: quita el bucle.';

  @override
  String get settings_audio_block_noGuitarInput =>
      'Asigna la entrada de guitarra en Ajustes · Audio.';

  @override
  String get settings_audio_block_noInputDevice =>
      'Elige un dispositivo de entrada en Ajustes · Audio.';

  @override
  String get settings_audio_block_outputDisconnected =>
      'El dispositivo de salida no está conectado.';

  @override
  String settings_audio_block_rateMismatch(num deviceHz, num workingHz) {
    final intl.NumberFormat deviceHzNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String deviceHzString = deviceHzNumberFormat.format(deviceHz);
    final intl.NumberFormat workingHzNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String workingHzString = workingHzNumberFormat.format(workingHz);

    return 'El dispositivo está a $deviceHzString kHz y la frecuencia de trabajo es $workingHzString kHz';
  }

  @override
  String settings_audio_block_sessionUnavailable(String detail) {
    return '$detail';
  }

  @override
  String settings_audio_block_speed(num rate) {
    return 'Solo se graba a velocidad 100 %: pon el tempo al 100 %.';
  }

  @override
  String get settings_audio_calibrate => 'Calibrar latencia';

  @override
  String settings_audio_calibrated(num ms, String date) {
    final intl.NumberFormat msNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String msString = msNumberFormat.format(ms);

    return 'Calibrada · $msString ms · $date';
  }

  @override
  String get settings_audio_calNote =>
      'Un pulso de prueba mide el retardo de ida y vuelta del dispositivo.';

  @override
  String get settings_audio_calTitle => 'Calibración';

  @override
  String get settings_audio_channelsNote =>
      'Qué entra y qué sale por cada canal del dispositivo.';

  @override
  String get settings_audio_channelsTitle => 'Canales';

  @override
  String get settings_audio_chosenFallback => 'Dispositivo elegido';

  @override
  String settings_audio_deviceDisconnected(String name) {
    return '$name · desconectado';
  }

  @override
  String get settings_audio_deviceNote =>
      'Por dónde suena el backing y por dónde entra tu guitarra.';

  @override
  String settings_audio_deviceOption(String name, int channels) {
    return '$name · $channels can.';
  }

  @override
  String get settings_audio_deviceTitle => 'Dispositivo';

  @override
  String get settings_audio_guitarIn => 'Entrada de guitarra';

  @override
  String get settings_audio_input => 'Dispositivo de entrada';

  @override
  String settings_audio_inputN(int n) {
    return 'Entrada $n';
  }

  @override
  String settings_audio_inputsNM(int n, int m) {
    return 'Entradas $n y $m';
  }

  @override
  String get settings_audio_latency => 'Latencia';

  @override
  String get settings_audio_noInput => 'Ninguna';

  @override
  String get settings_audio_output => 'Dispositivo de salida';

  @override
  String get settings_audio_rate => 'Frecuencia de trabajo';

  @override
  String settings_audio_rateMismatch(String device, String working) {
    return 'El dispositivo está a $device y la frecuencia de trabajo es $working';
  }

  @override
  String get settings_audio_rateMismatchHint =>
      'Grabar y calibrar quedan bloqueados; el backing suena igual.';

  @override
  String get settings_audio_systemOutput => 'Salida del sistema';

  @override
  String get settings_audio_uncalibrated => 'Sin calibrar';

  @override
  String settings_audio_useRate(String rate) {
    return 'Usar $rate como frecuencia de trabajo';
  }

  @override
  String get settings_cal_cancel => 'Cancelar';

  @override
  String get settings_cal_close => 'Cerrar';

  @override
  String settings_cal_correctedNote(int n) {
    return '$n de este tema, hechas sin calibrar';
  }

  @override
  String get settings_cal_done => 'Calibrada';

  @override
  String get settings_cal_errorTitle => 'No se pudo calibrar';

  @override
  String get settings_cal_noSignalHint =>
      'Comprueba el cable de una salida del dispositivo a la entrada de guitarra, y que la entrada elegida sea esa. Después repite.';

  @override
  String get settings_cal_noSignalTitle => 'No llegó la señal de prueba';

  @override
  String get settings_cal_retry => 'Repetir';

  @override
  String get settings_cal_rigNone =>
      'sin canal de referencia: la latencia calibrada vale tal cual';

  @override
  String settings_cal_rigNote(num ms) {
    return '$ms ms · se corregirá en cada toma';
  }

  @override
  String get settings_cal_rowCorrected => 'Tomas corregidas';

  @override
  String get settings_cal_rowLatency => 'Latencia';

  @override
  String get settings_cal_rowRig => 'Retardo del rig';

  @override
  String get settings_cal_rowSpread => 'Dispersión';

  @override
  String get settings_cal_running =>
      'Midiendo… no toques la guitarra ni muevas el cable.';

  @override
  String get settings_cal_saturatedHint =>
      'Baja el volumen de salida del dispositivo (con una pedalera, el del rig o el de la salida) y repite.';

  @override
  String get settings_cal_saturatedTitle => 'La señal llegó saturada';

  @override
  String get settings_cal_start => 'Empezar';

  @override
  String get settings_cal_step1 =>
      'Conecta con un cable una salida del dispositivo a su entrada de guitarra.';

  @override
  String get settings_cal_step2 =>
      'Con una pedalera, carga un rig vacío y baja el volumen de salida: el bucle realimenta (entrada, rig, salida, cable, entrada).';

  @override
  String get settings_cal_step3 =>
      'La prueba son 10 pitidos agudos en unos 5 segundos. Mide el retardo de ida y vuelta, que es el desfase que tendrá una toma respecto al backing que se oye.';

  @override
  String get settings_cal_title => 'Calibrar latencia';

  @override
  String get settings_cal_unstableHint =>
      'Carga un rig vacío o sin delay ni reverb, cierra otras apps de audio y repite.';

  @override
  String settings_cal_unstableTitle(num ms) {
    return 'Las medidas no coinciden entre sí (dispersión de $ms ms)';
  }

  @override
  String get settingsVideoAnchor => '';

  @override
  String get settings_video_camera => 'Cámara';

  @override
  String settings_video_cameraDisconnected(String name) {
    return '$name · desconectada';
  }

  @override
  String get settings_video_cameraTitle => 'Cámara';

  @override
  String get settings_video_chosenFallback => 'Cámara elegida';

  @override
  String get settings_video_chosenOff => 'La cámara elegida está desconectada.';

  @override
  String get settings_video_denied =>
      'ToneForge no tiene permiso para usar la cámara.';

  @override
  String get settings_video_exportNote => 'Se puede cambiar en cada montaje.';

  @override
  String get settings_video_exportTitle => 'Exportación por defecto';

  @override
  String get settings_video_format => 'Formato de vídeo';

  @override
  String get settings_video_fps => 'Fotogramas por segundo';

  @override
  String settings_video_inUse(String name) {
    return 'En uso: $name.';
  }

  @override
  String get settings_video_none => 'No hay ninguna cámara conectada.';

  @override
  String get settings_video_offset => 'Desfase por defecto de esta cámara';

  @override
  String settings_video_openFailed(String error) {
    return 'No se pudo abrir la cámara ($error).';
  }

  @override
  String get settings_video_openSystem_mac => 'Abrir Ajustes del Sistema';

  @override
  String get settings_video_openSystem_win => 'Abrir Configuración';

  @override
  String get settings_video_resolution => 'Resolución';

  @override
  String get settings_video_simulated => 'Vista previa simulada';

  @override
  String get settings_video_stemWavs => 'WAV de cada pista';

  @override
  String get settings_video_syncNote =>
      'Se ajusta al terminar cada toma; este es el valor con el que empieza la siguiente.';

  @override
  String get settings_video_syncTitle => 'Sincronía';

  @override
  String get settings_video_systemDefault => 'Por defecto del sistema';

  @override
  String get settings_video_titleOverlay => 'Rótulo con el título del tema';

  @override
  String get settings_video_volume => 'Volumen';

  @override
  String get settings_video_volumeValue => 'normalizado a −14 LUFS';

  @override
  String get montageAnchor => '';

  @override
  String get settingsAnchor => '';

  @override
  String get settings_lang_en => 'English';

  @override
  String get settings_lang_es => 'Español';

  @override
  String get settings_lang_label => 'Idioma';

  @override
  String get settings_lang_title => 'Idioma';

  @override
  String get settings_lib_cancel => 'Cancelar';

  @override
  String get settings_lib_change => 'Cambiar carpeta';

  @override
  String get settings_lib_clean => 'Limpiar tomas descartadas y stems';

  @override
  String get settings_lib_cleanTitle => 'Limpiar toda la biblioteca';

  @override
  String get settings_lib_folder => 'Carpeta de proyectos';

  @override
  String get settings_lib_moveHere => 'Mover los temas aquí';

  @override
  String settings_lib_moving(String percent) {
    return 'Moviendo $percent';
  }

  @override
  String get settings_lib_note =>
      'Una carpeta por tema, con sus stems, tomas y vídeo.';

  @override
  String get settings_lib_pointOnly => 'Solo apuntar a esta carpeta';

  @override
  String settings_lib_relocateMessage(String path) {
    return '«$path»: ¿mover los temas existentes a la carpeta nueva o solo apuntar a ella?';
  }

  @override
  String get settings_lib_title => 'Biblioteca';

  @override
  String get settings_lib_usage => 'Espacio usado';

  @override
  String get settings_lib_workInProgress =>
      'Hay trabajo en curso. Espera a que terminen las separaciones y vuelve a cambiar la carpeta.';

  @override
  String get settings_models_delete => 'Borrar';

  @override
  String get settings_models_deleteMessage =>
      'Se volverá a descargar la próxima vez que separes un tema.';

  @override
  String get settings_models_deleteTitle => 'Borrar el modelo';

  @override
  String get settings_models_download => 'Descargar';

  @override
  String settings_models_downloading(String percent) {
    return 'Descargando $percent';
  }

  @override
  String get settings_models_error => 'Error';

  @override
  String settings_models_installed(String size) {
    return 'Descargado · $size';
  }

  @override
  String get settings_models_installing => 'Instalando…';

  @override
  String get settings_models_note => 'Se descargan la primera vez que se usan.';

  @override
  String settings_models_pending(String size) {
    return 'Pendiente · $size';
  }

  @override
  String get settings_models_title => 'Modelos';

  @override
  String get settings_models_verifying => 'Verificando…';

  @override
  String get settings_subtitle =>
      'Se configura una vez y lo usan todas las pantallas. Se guarda en tu perfil de equipo.';

  @override
  String get settings_tabAudio => 'Audio';

  @override
  String get settings_tabLibrary => 'Biblioteca';

  @override
  String get settings_tabVideo => 'Cámara y vídeo';

  @override
  String get settings_tools_checking => 'comprobando…';

  @override
  String get settings_tools_embedded => 'embebida';

  @override
  String get settings_tools_note =>
      'Importar desde enlace usa yt-dlp, Deno y ffmpeg, que van dentro de la app. Si YouTube cambia y las descargas fallan, actualiza yt-dlp.';

  @override
  String get settings_tools_revert => 'Volver a la embebida';

  @override
  String get settings_tools_title => 'Fuentes externas';

  @override
  String get settings_tools_unavailable => 'no disponible';

  @override
  String get settings_tools_update => 'Actualizar yt-dlp';

  @override
  String get settings_tools_updated => 'actualizada';

  @override
  String settings_tools_updateDone(String version) {
    return 'yt-dlp actualizado a $version.';
  }

  @override
  String settings_tools_upToDate(String version) {
    return 'Ya tienes la última versión ($version).';
  }

  @override
  String get montageAddCut => 'Añadir corte';

  @override
  String get montageAddCutHelp =>
      'Crea un corte en la posición de la vista previa';

  @override
  String montageAudioOnlyParts(String parts) {
    return 'Sin vídeo (solo audio, sin recuadro): $parts.';
  }

  @override
  String montageAutoPart(String part) {
    return 'Automática ($part)';
  }

  @override
  String get montageBand => 'Tramo del vídeo';

  @override
  String get montageCaption => 'Rótulo con título y artista';

  @override
  String montageClipped(String file) {
    return '$file: recortado';
  }

  @override
  String get montageClose => 'Cerrar';

  @override
  String get montageCodecH264 => 'H.264';

  @override
  String get montageCodecHevc => 'HEVC';

  @override
  String get montageContainer => 'Contenedor';

  @override
  String get montageContainerMov => 'MOV';

  @override
  String get montageContainerMp4 => 'MP4';

  @override
  String get montageCutDelete => 'Eliminar corte';

  @override
  String montageCutFrom(String t) {
    return 'Desde $t manda';
  }

  @override
  String get montageCutGapsToggle => 'Cortar huecos sin tomas';

  @override
  String montageCutNoTake(String t) {
    return 'Sin toma en $t';
  }

  @override
  String get montageCutPartFallback => 'La parte';

  @override
  String montageCutUncovered(String t, String part) {
    return '$t · $part no tiene toma aquí: se ve el automático';
  }

  @override
  String get montageEmptyNoSongs =>
      'Aún no hay temas con tomas grabadas. Graba alguna parte con vídeo en Grabar.';

  @override
  String montageErrExport(String error) {
    return 'No se pudo exportar el vídeo ($error)';
  }

  @override
  String get montageErrNoTakes => 'No hay tomas con vídeo que montar.';

  @override
  String get montageExport => 'Exportar vídeo';

  @override
  String get montageExportCancel => 'Cancelar exportación';

  @override
  String montageExportDone(String path) {
    return 'Vídeo exportado: $path';
  }

  @override
  String get montageExportSection => 'Exportación';

  @override
  String montageExportStage(String stage) {
    return '$stage…';
  }

  @override
  String get montageExportWait =>
      'Espera a que termine el análisis del encuadre';

  @override
  String get montageFormat => 'Formato';

  @override
  String montageFpsLabel(double n) {
    final intl.NumberFormat nNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String nString = nNumberFormat.format(n);

    return '$nString fps';
  }

  @override
  String get montageGoRecord => 'Ir a Grabar';

  @override
  String get montageFrames => 'Fotogramas';

  @override
  String get montageFramingDone => 'Hecho';

  @override
  String get montageFramingFixedHelp =>
      'Caja automática: arrástrala para moverla; el punto de la esquina la escala.';

  @override
  String get montageFramingFixedHelpManual =>
      'Ajuste manual: arrastra la caja para moverla; el punto de la esquina la escala.';

  @override
  String get montageFramingFollow => 'Seguir la guitarra';

  @override
  String get montageFramingFollowHelp =>
      'El recorte sigue la trayectoria de la guitarra; arrastra sobre el fotograma para desplazarlo.';

  @override
  String get montageFramingInstant => 'Instante';

  @override
  String get montageFramingNoImage => 'Sin imagen en este instante';

  @override
  String get montageFramingReanalyze => 'Reanalizar';

  @override
  String get montageFramingReset => 'Restablecer';

  @override
  String montageFramingOffsetX(String v) {
    return 'Desplazamiento X, con valor $v';
  }

  @override
  String montageFramingOffsetY(String v) {
    return 'Desplazamiento Y, con valor $v';
  }

  @override
  String montageFramingTitle(String part) {
    return 'Encuadre · $part';
  }

  @override
  String montageFramingZoom(String z) {
    return 'Zoom, con valor ×$z';
  }

  @override
  String get montageKeepAspect => 'Mantener aspect ratio de vídeo';

  @override
  String get montageKeepAspectHelp => 'Solo en apilado y plano único';

  @override
  String get montageLayout => 'Layout';

  @override
  String montageLegend(String anticipation) {
    return 'Barra llena = en pantalla; el contorno discontinuo es lo grabado; lo rayado son huecos cortados. La solista solo aparece en el solo y su entrada empieza $anticipation antes de la primera nota. Clic para mover la vista previa.';
  }

  @override
  String get montageLegendCuts =>
      ' En el carril Plano, clic para añadir un corte (se ajusta al pulso), clic en una marca para elegir la guitarra y arrastra para moverla.';

  @override
  String get montageLimiter => 'Limitador';

  @override
  String montageLimiterApplied(double db) {
    final intl.NumberFormat dbNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dbString = dbNumberFormat.format(db);

    return ' · limitador −$dbString dB';
  }

  @override
  String montageLoudness(double lufs, double tp, String suffix) {
    final intl.NumberFormat lufsNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String lufsString = lufsNumberFormat.format(lufs);
    final intl.NumberFormat tpNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String tpString = tpNumberFormat.format(tp);

    return 'Sonoridad final: $lufsString LUFS · pico real $tpString dBTP$suffix';
  }

  @override
  String get montageLimiterBoth =>
      'El limitador no llegó a −14 LUFS y −1 dBTP a la vez: la mezcla queda en los valores mostrados.';

  @override
  String get montageLimiterIdle => ' · limitador sin actuar';

  @override
  String get montageLimiterPeak =>
      'Se limitó la ganancia para no pasar de −1 dBTP: la mezcla queda por debajo de −14 LUFS.';

  @override
  String get montageNoTake => 'Sin toma';

  @override
  String get montageNoVideoBody =>
      'El montaje usa la mejor toma de cada parte. Graba alguna parte con la cámara y vuelve.';

  @override
  String get montageNoVideoTitle => 'Aún no hay tomas con vídeo';

  @override
  String get montageNormalize => 'Volumen normalizado a -14 LUFS';

  @override
  String get montageNotNormalized => '(sin normalizar)';

  @override
  String get montagePartNames => 'Nombre de cada parte';

  @override
  String get montagePickSong => 'Elige un tema';

  @override
  String get montagePlane => 'Plano';

  @override
  String montagePreviewTitle(String canvas) {
    return 'Vista previa · $canvas';
  }

  @override
  String get montageResolution => 'Resolución';

  @override
  String montageResolutionCustom(int width, int height) {
    return '$width×$height';
  }

  @override
  String get montageResolutionLabel720 => '720p';

  @override
  String get montageResolutionLabel1080 => '1080p';

  @override
  String get montageResolutionLabel4K => '4K';

  @override
  String get montageRevealExplorer => 'Mostrar en el Explorador de archivos';

  @override
  String get montageRevealFinder => 'Mostrar en Finder';

  @override
  String get montageSingleRhythm => 'Rítmica del plano único';

  @override
  String montageTakesCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n tomas',
      one: '1 toma',
    );
    return '$_temp0';
  }

  @override
  String get montageTitle => 'Montaje';

  @override
  String get montageTrackWAVs => 'WAV de cada pista';

  @override
  String montageTracksDir(String path) {
    return 'WAV por pista en $path';
  }

  @override
  String get montageTransitions => 'Transiciones';

  @override
  String get montageCutAuto => 'Automático';

  @override
  String get montageCutsClear => 'Quitar cortes';

  @override
  String get montageFramingOffsetXLabel => 'Desplazamiento X';

  @override
  String get montageFramingOffsetYLabel => 'Desplazamiento Y';

  @override
  String montageFramingStatusAnalyzing(int percent) {
    return 'Analizando la guitarra… $percent %';
  }

  @override
  String montageFramingStatusDetected(int detected, int samples) {
    return 'Guitarra detectada en $detected de $samples muestras.';
  }

  @override
  String montageFramingStatusFailed(String message) {
    return 'No se pudo analizar la toma ($message).';
  }

  @override
  String get montageFramingStatusNoDetection =>
      'Sin detección: se usa el fotograma entero, centrado. Puedes colocar la caja a mano.';

  @override
  String get montageFramingStatusQueued => 'En cola para analizar la guitarra…';

  @override
  String get montageFramingZoomLabel => 'Zoom';

  @override
  String get montageLaneAudioOnly => 'Solo audio';

  @override
  String get montageLaneDragHelp => 'Arrastra para reordenar los recuadros';

  @override
  String get montageLaneFraming => 'Encuadre';

  @override
  String get montageLaneNoSolos => 'Sin solos marcados';

  @override
  String get montageLayoutGridDesc => 'Landscape · 3 o 4 tomas';

  @override
  String get montageLayoutGridName => 'Rejilla';

  @override
  String get montageLayoutSideDesc => 'Landscape · 1920 × 1080';

  @override
  String get montageLayoutSideName => 'Lado a lado';

  @override
  String get montageLayoutSingleLandscapeDesc =>
      'Landscape · rítmica y solista';

  @override
  String get montageLayoutSinglePortraitDesc => 'Portrait · rítmica y solista';

  @override
  String get montageLayoutSingleName => 'Plano único';

  @override
  String get montageLayoutStackDesc => 'Portrait · 1080 × 1920';

  @override
  String get montageLayoutStackName => 'Apilado';

  @override
  String get montageRetry => 'Reintentar';

  @override
  String get montageTransitionAnticipation => 'Anticipación al solo';

  @override
  String get montageTransitionAudioFade => 'Fundido de audio';

  @override
  String get montageTransitionAudioFadeValue => '80 ms';

  @override
  String get montageTransitionCorners => 'Esquinas';

  @override
  String get montageTransitionCornersValue => 'Redondeadas + sombra';

  @override
  String get montageTransitionEdgeFade => 'Fundido de entrada y salida';

  @override
  String get montageTransitionEdgeFadeValue => '1 compás';

  @override
  String get montageTransitionEntry => 'Entrada';

  @override
  String get montageTransitionEntryValue => 'Escala 92→100 % + nitidez';

  @override
  String get montageTransitionRelocate => 'Recolocación';

  @override
  String get montageTransitionRelocateValue => 'Muelle · 0,5 s';

  @override
  String get errorAnchor => '';

  @override
  String get error_unknown => 'Error desconocido';

  @override
  String get error_importNoticeM4aFallback =>
      'Sin Opus: descargado en M4A, agudos hasta ~16 kHz';

  @override
  String error_separationFailed(String detail) {
    return '$detail';
  }

  @override
  String error_analysisFailed(String detail) {
    return '$detail';
  }

  @override
  String error_guitarSplitFailed(String detail) {
    return '$detail';
  }

  @override
  String error_videoConversionFailed(String detail) {
    return '$detail';
  }

  @override
  String error_playlistSeparateFailed(String title, String detail) {
    return 'No se pudo separar $title: $detail';
  }

  @override
  String error_importUnsupportedFormat(String name) {
    return 'Formato no admitido (wav, flac o mp3): $name';
  }

  @override
  String error_importFileNotFound(String path) {
    return 'No existe el fichero: $path';
  }

  @override
  String error_takeNotFound(String takeId) {
    return 'No hay ninguna toma con id $takeId.';
  }

  @override
  String get error_takeAudioMissing =>
      'La toma no existe o no tiene audio procesado.';

  @override
  String error_deleteFailed(String detail) {
    return 'No se pudo eliminar del disco: $detail';
  }

  @override
  String error_trashFailed(String detail) {
    return 'No se pudo mover a la Papelera: $detail';
  }

  @override
  String error_internal(String detail) {
    return '$detail';
  }

  @override
  String get error_relocateInProgress => 'Ya se está cambiando la carpeta.';

  @override
  String get error_projectFolderMissing => 'La carpeta del tema no existe.';

  @override
  String error_libraryRevealFailed(String detail) {
    return 'No se pudo abrir la carpeta: $detail';
  }

  @override
  String error_revealFileFailed(String detail) {
    return 'No se pudo mostrar el fichero: $detail';
  }

  @override
  String get error_noProjectsFolder =>
      'No hay carpeta de proyectos configurada.';

  @override
  String error_projectsFolderMissing(String path) {
    return 'La carpeta de proyectos no existe: $path';
  }

  @override
  String error_projectsFolderSaveFailed(String detail) {
    return 'No se pudo guardar la carpeta de proyectos: $detail';
  }

  @override
  String error_playlistItemNotFound(String id) {
    return 'Ese tema no está en la lista ($id).';
  }

  @override
  String get error_playlistCandidateNotFound =>
      'Ese candidato no es de este tema.';

  @override
  String get error_separationAudioMissing => 'Falta el audio del tema.';

  @override
  String get audioErrorNotConnected =>
      'No se pudo reproducir: la salida de audio no está conectada. Revísala en Ajustes.';

  @override
  String get audioErrorSampleRate =>
      'No se pudo reproducir: la salida de audio funciona a otra frecuencia de muestreo.';

  @override
  String get audioErrorBusy =>
      'No se pudo reproducir: otra aplicación está usando la salida de audio.';

  @override
  String get audioErrorUnavailable =>
      'No se pudo reproducir: la salida de audio no abre.';

  @override
  String error_profileSaveFailed(String detail) {
    return 'No se pudo guardar el perfil: $detail';
  }

  @override
  String error_calibrationSaveFailed(String detail) {
    return 'No se pudo guardar la calibración: $detail';
  }

  @override
  String get error_calibrationNoSettings => 'No hay configuración de audio.';

  @override
  String error_hostRateMismatch(String rate) {
    return 'Este tema no está a la frecuencia de trabajo ($rate): no se puede grabar.';
  }

  @override
  String get error_hostNoStems =>
      'Este tema no tiene stems para sonar de fondo: no se puede grabar.';

  @override
  String error_hostDeviceFailed(String detail) {
    return 'No se pudo usar el dispositivo para el backing ($detail).';
  }

  @override
  String error_takeSaveFailed(String detail) {
    return 'No se pudo guardar la toma: $detail';
  }

  @override
  String error_recordStartFailed(String detail) {
    return 'No se pudo empezar a grabar: $detail';
  }

  @override
  String error_takeInterrupted(String detail) {
    return '$detail a mitad de la toma: se guardó lo grabado.';
  }

  @override
  String get error_audioReasonDeviceDisconnected =>
      'Se desconectó el dispositivo.';

  @override
  String error_audioReasonSampleRateChanged(String rate) {
    return 'El dispositivo cambió a $rate.';
  }

  @override
  String get error_audioReasonDeviceNotOpen =>
      'El dispositivo no está abierto.';

  @override
  String get error_audioReasonBackingNotPlaying =>
      'El backing no está sonando por el dispositivo.';

  @override
  String get error_takeRigDelayUnreliable =>
      'No se pudo medir con fiabilidad el retardo del rig en esta toma (mucho delay o reverb): se usó el último valor bueno.';

  @override
  String get error_takeNoSink => 'No hay dónde guardar la toma.';

  @override
  String error_recordFailed(String detail) {
    return 'No se pudo grabar la toma ($detail).';
  }

  @override
  String get error_projectOrphanTakes =>
      'Este proyecto tiene tomas en disco sin índice; no se ha modificado. Restaura `project.json` desde la copia `.bak`.';

  @override
  String error_takeDeleteFailed(String detail) {
    return 'No se pudo borrar la toma ($detail).';
  }

  @override
  String error_loadStemsFailed(String detail) {
    return 'No se pudieron cargar los stems ($detail).';
  }

  @override
  String error_loadAudioOutputFailed(String detail) {
    return 'No se pudo abrir la salida de audio ($detail).';
  }

  @override
  String error_loadTakesFailed(String detail) {
    return 'No se pudieron cargar tus tomas anteriores ($detail).';
  }

  @override
  String error_takeProjectSaveFailed(String detail) {
    return 'No se pudo guardar la toma en el proyecto ($detail).';
  }

  @override
  String get error_takeProjectSaveUnsupported =>
      'No se pudo guardar la toma en el proyecto (este almacén no guarda tomas).';

  @override
  String get error_recordCameraNone =>
      'No hay ninguna cámara conectada. Se grabará solo el audio.';

  @override
  String get error_recordCameraChosenMissing =>
      'La cámara elegida en Ajustes no está conectada. Se grabará solo el audio.';

  @override
  String get error_recordCameraDisconnected =>
      'Se desconectó la cámara. Se grabará solo el audio.';

  @override
  String error_recordCameraOpenFailed(String detail) {
    return 'No se pudo abrir la cámara ($detail). Se grabará solo el audio.';
  }

  @override
  String get error_previewCameraNone => 'No hay ninguna cámara conectada.';

  @override
  String get error_previewCameraChosenMissing =>
      'La cámara elegida está desconectada.';

  @override
  String get error_previewCameraDenied =>
      'ToneForge no tiene permiso para usar la cámara.';

  @override
  String error_previewCameraOpenFailed(String detail) {
    return 'No se pudo abrir la cámara ($detail).';
  }

  @override
  String error_cameraPrivacyOpenFailed(String detail) {
    return 'No se pudieron abrir los ajustes del sistema: $detail';
  }

  @override
  String error_projectReadFailed(String detail) {
    return 'No se pudo leer project.json: $detail';
  }

  @override
  String get error_takeNoAudio => 'Esta toma no tiene audio que reproducir.';

  @override
  String error_takeLoadFailed(String detail) {
    return 'No se pudo preparar la toma ($detail).';
  }

  @override
  String error_videoFailed(String detail) {
    return 'No se pudo convertir el vídeo de esta toma a H.264: $detail.';
  }

  @override
  String error_videoUnreadable(String detail) {
    return 'No se pudo leer el vídeo ($detail)';
  }

  @override
  String error_videoFfmpegFailed(String detail) {
    return 'ffmpeg no pudo convertirlo ($detail)';
  }

  @override
  String error_videoVerificationFailed(String detail) {
    return 'La conversión no pasó la verificación: $detail; se conserva el original';
  }

  @override
  String error_calRowLatency(num ms, num samples) {
    final intl.NumberFormat msNumberFormat =
        intl.NumberFormat.decimalPatternDigits(
          locale: localeName,
          decimalDigits: 2,
        );
    final String msString = msNumberFormat.format(ms);
    final intl.NumberFormat samplesNumberFormat =
        intl.NumberFormat.decimalPatternDigits(
          locale: localeName,
          decimalDigits: 1,
        );
    final String samplesString = samplesNumberFormat.format(samples);

    return 'Latencia: $msString ms · $samplesString muestras';
  }

  @override
  String error_calRowSpread(num ms, num samples) {
    final intl.NumberFormat msNumberFormat =
        intl.NumberFormat.decimalPatternDigits(
          locale: localeName,
          decimalDigits: 3,
        );
    final String msString = msNumberFormat.format(ms);
    final intl.NumberFormat samplesNumberFormat =
        intl.NumberFormat.decimalPatternDigits(
          locale: localeName,
          decimalDigits: 1,
        );
    final String samplesString = samplesNumberFormat.format(samples);

    return 'Dispersión: $msString ms · $samplesString muestras';
  }

  @override
  String error_calRowRigDelay(num ms) {
    final intl.NumberFormat msNumberFormat =
        intl.NumberFormat.decimalPatternDigits(
          locale: localeName,
          decimalDigits: 2,
        );
    final String msString = msNumberFormat.format(ms);

    return 'Retardo del rig: $msString ms · se corregirá en cada toma';
  }

  @override
  String get error_calRowRigDelayNone =>
      'Retardo del rig: sin canal de referencia: la latencia calibrada vale tal cual';

  @override
  String error_calRowCorrectedTakes(int count) {
    return 'Tomas corregidas: $count de este tema, hechas sin calibrar';
  }

  @override
  String error_montagePreviewFailed(String detail) {
    return 'No se pudo preparar la vista previa ($detail).';
  }

  @override
  String error_montagePreviewVideoFailed(String detail) {
    return 'No se pudo preparar la vista previa: $detail';
  }

  @override
  String error_montagePreviewComposeFailed(String detail) {
    return 'No se pudo componer la vista previa ($detail).';
  }

  @override
  String error_montageAudioMixFailed(String detail) {
    return 'No se pudo mezclar el audio de la vista previa ($detail).';
  }

  @override
  String error_montageAudioOpenFailed(String detail) {
    return 'No se pudo abrir el audio de la vista previa ($detail).';
  }

  @override
  String error_audioPlayFailed(String detail) {
    return 'No se pudo reproducir: la salida de audio no abre ($detail).';
  }

  @override
  String error_audioOpenFailed(String detail) {
    return 'No se pudo abrir la salida de audio ($detail).';
  }

  @override
  String error_montageExportFailed(String detail) {
    return 'No se pudo exportar el vídeo ($detail).';
  }

  @override
  String get error_montageStageMixing => 'Mezclando el audio';

  @override
  String get error_montageStageEncoding => 'Codificando el vídeo';

  @override
  String get error_montageNoVideoTakes => 'No hay tomas con vídeo que montar.';

  @override
  String get error_montageExportRunning => 'Ya hay una exportación en curso.';

  @override
  String get error_montageVideosConverting =>
      'Hay vídeos de tomas convirtiéndose a H.264 (o con la conversión fallida): espera a que acaben.';

  @override
  String get error_montageFramingPending =>
      'El análisis de encuadre aún no ha terminado.';

  @override
  String get error_montageTakeNoVideo => 'La toma no tiene vídeo.';

  @override
  String error_montageFrameReadFailed(String detail) {
    return 'No se pudo leer el fotograma de la toma ($detail).';
  }

  @override
  String get error_montageTakeNoFrame =>
      'La toma no tiene imagen en ese instante.';

  @override
  String error_montageFrameSaveFailed(String detail) {
    return 'No se pudo guardar el fotograma ($detail).';
  }

  @override
  String get error_backingNoStems => 'El tema no tiene stems que reproducir.';

  @override
  String error_studySectionsSaveFailed(String detail) {
    return 'No se pudieron guardar las secciones: $detail';
  }

  @override
  String error_studySaveFailed(String detail) {
    return 'No se pudo guardar el estudio: $detail';
  }

  @override
  String error_studyNamesSaveFailed(String detail) {
    return 'No se pudieron guardar los nombres: $detail';
  }

  @override
  String error_studyGuitarOptionsSaveFailed(String detail) {
    return 'No se pudieron guardar las opciones: $detail';
  }

  @override
  String get error_guitarLeadModelUnavailable =>
      'Modelo de solista no disponible';

  @override
  String error_guitarLeadModelUnavailableDetail(String detail) {
    return 'Modelo de solista no disponible: $detail';
  }

  @override
  String error_modelUnavailableHttp(String modelName, String status) {
    return 'No se pudo descargar el modelo «$modelName» (HTTP $status).';
  }

  @override
  String error_modelUnavailableOffline(String modelName) {
    return 'Falta el modelo «$modelName» y no hay conexión.';
  }

  @override
  String error_modelUnavailable(String modelName, String detail) {
    return 'No se pudo preparar el modelo «$modelName»: $detail';
  }

  @override
  String error_modelMissingLocal(String modelName, String path) {
    return 'Falta el modelo «$modelName»; cópialo en $path';
  }

  @override
  String get error_separationHelperMissing =>
      'No se encuentra el helper de separación (tf-separate) junto a la app.';

  @override
  String error_separationMemoryLimit(String gb) {
    return 'La separación superó el límite de memoria ($gb GB).';
  }

  @override
  String error_separationHelperFailed(String code) {
    return 'El helper de separación falló (código $code).';
  }

  @override
  String error_separationHelperFailedTail(String code, String tail) {
    return 'El helper de separación falló (código $code). $tail';
  }

  @override
  String error_separationInvalidInput(String detail) {
    return 'Entrada no válida: $detail';
  }

  @override
  String get error_separationNotFinished =>
      'El tema no tiene una separación terminada.';

  @override
  String get error_tabMissingTrack => 'Falta «track».';

  @override
  String error_tabUnknownTrack(String track) {
    return 'Pista desconocida: $track.';
  }

  @override
  String get error_tabBadSource =>
      '«source» debe ser «automatic» o «songsterr».';

  @override
  String get error_tabNoLibrary => 'No hay biblioteca donde guardar la fuente.';

  @override
  String error_tabSourceSaveFailed(String detail) {
    return 'No se pudo guardar la fuente: $detail';
  }

  @override
  String get error_tabNoScore => 'Aún no hay partitura.';

  @override
  String get error_tabNotReadyTranscribe =>
      'La tablatura no está lista para transcribir.';

  @override
  String error_tabTrackNotTranscribable(String track) {
    return 'La pista «$track» no se puede transcribir.';
  }

  @override
  String error_tabUnknownSpanAction(String action) {
    return 'Acción de tramo desconocida: $action.';
  }

  @override
  String get error_tabPositionNotInScore =>
      'Esa posición no está en la partitura.';

  @override
  String get error_tabNotReady => 'La tablatura no está lista.';

  @override
  String get error_tabValueNotDigit => '«value» debe ser un dígito.';

  @override
  String error_tabUnknownDrumPiece(String piece) {
    return 'Pieza de batería desconocida: $piece.';
  }

  @override
  String error_tabUnknownOrnament(String name) {
    return 'Adorno desconocido: $name.';
  }

  @override
  String get error_tabMissingTrackPreset =>
      'Faltan «track» y «preset» válidos.';

  @override
  String error_tabUnknownEditOp(String op) {
    return 'Operación de edición desconocida: $op.';
  }

  @override
  String get error_tabNoScoreToExport => 'Aún no hay partitura que exportar.';

  @override
  String get error_tabBadBase64 => '«data» no es base64 válido.';

  @override
  String error_tabExportSaveFailed(String file, String detail) {
    return 'No se pudo guardar $file: $detail';
  }

  @override
  String error_tabNoticeRedone(String redone) {
    return 'Se han rehecho: $redone. Su audio cambió, así que se perdieron las ediciones de esas pistas.';
  }

  @override
  String error_tabNoticeTranscriptionBoth(String shifted, String dropped) {
    return 'Transcripción: $shifted notas fuera del registro de la afinación se subieron o bajaron una octava y $dropped se quitaron por no caber en las cuerdas.';
  }

  @override
  String error_tabNoticeTranscriptionShifted(String shifted) {
    return 'Transcripción: $shifted notas fuera del registro de la afinación se subieron o bajaron una octava.';
  }

  @override
  String error_tabNoticeTranscriptionDropped(String dropped) {
    return 'Transcripción: $dropped se quitaron por no caber en las cuerdas.';
  }

  @override
  String error_tabDetail(String detail) {
    return '$detail';
  }

  @override
  String error_tabSoundfontMissing(String path) {
    return 'Falta el soundfont de la síntesis ($path).';
  }

  @override
  String get error_tabFlashNoHits => 'No hay golpes seleccionados.';

  @override
  String get error_tabFlashNoNotes => 'No hay ninguna nota seleccionada.';

  @override
  String error_tabFlashTuningReport(String shifted, String dropped) {
    return '$shifted notas se movieron una octava y $dropped se quitaron por no caber en la afinación.';
  }

  @override
  String error_tabFlashSaveFailed(String detail) {
    return 'No se pudo guardar la tablatura: $detail';
  }

  @override
  String error_tabFlashSynthFailed(String detail) {
    return 'No se pudo sintetizar la pista: $detail';
  }

  @override
  String error_tabFlashExported(String file) {
    return 'Guardado $file.';
  }

  @override
  String get error_tabEditNothingSelected => 'No hay nada seleccionado.';

  @override
  String get error_tabEditWrongTrackKind =>
      'Esa edición no vale para esta pista.';

  @override
  String get error_tabEditNoString => 'No hay otra cuerda en esa dirección.';

  @override
  String get error_tabEditFretRange => 'El traste saldría de 0–24.';

  @override
  String get error_tabEditStringOccupied =>
      'Ya hay una nota en esa cuerda en ese punto.';

  @override
  String get error_tabEditInvalidPosition =>
      'Esa posición no está en la rejilla de la pista.';

  @override
  String get error_tabEditInvalidDuration => 'Esa duración no cabe.';

  @override
  String get error_tabEditNoTieOrigin =>
      'No hay una nota anterior igual en esa cuerda a la que ligarla.';

  @override
  String get error_songsterrAligning => 'Alineando con el audio…';

  @override
  String get error_songsterrLoadUnsupported =>
      'Este programa no puede leer páginas de Songsterr.';

  @override
  String get error_songsterrLoadOffline => 'No se pudo cargar la página.';

  @override
  String get error_songsterrLoadTimeout =>
      'La página tardó demasiado en cargar.';

  @override
  String get error_songsterrLoadCancelled => 'Carga cancelada.';

  @override
  String error_songsterrLoadHttp(int status) {
    return 'La página respondió con el error $status.';
  }

  @override
  String get error_songsterrNothingToAlign =>
      'Ninguna pista de guitarra o bajo de Songsterr se pudo medir con el audio del tema.';

  @override
  String get error_songsterrNoBeatGrid =>
      'El tema aún no tiene análisis de pulso.';

  @override
  String error_songsterrPercent(int n) {
    return '$n %';
  }

  @override
  String error_songsterrGridSaveFailed(String detail) {
    return 'No se pudo guardar la rejilla de Songsterr: $detail';
  }
}
