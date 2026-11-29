# Fase 7f · Desvíos de núcleo

Un desvío es algo que la app SwiftUI hace y `AppCore` no ofrece, o hace distinto, o que se comporta distinto en Mac y en Windows. La 7c se da por cerrada en funcionalidad (Jorge, 22/11/2026): los desvíos se resuelven aquí.

## Regla (ADR-021, decisión 3)

1. Quien lo encuentra lo reporta con evidencia (`fichero:línea` en SwiftUI y en `AppCore`); `tf-docs` lo añade a la tabla.
2. **Hueco claro** (falta un método, un campo o un evento, y SwiftUI define sin ambigüedad el comportamiento): `tf-implementer` lo arregla en `AppCore` en la misma ola, con su test en `AppCoreTests` y su fixture en `Contract/fixtures/`. No se pregunta.
3. **Exige decisión** (hay que elegir comportamiento, o toca señal, audio, vídeo o sincronía, o cambia el modelo de datos): pregunta a Jorge con alternativas y una recomendada. La pantalla sigue con el resto.
4. **Solo de interfaz** (estado que no necesita persistir ni compartir: selección, plegado, filtro de búsqueda, foco): vive en Dart y no es un desvío de núcleo; se anota para que conste.
5. Nunca se suple en Dart un hueco de núcleo con lógica de negocio.

Estados: `abierto` · `en curso` · `resuelto (commit)` · `pregunta` · `interfaz` · `descartado`.

## Heredados de la 7c

Estado a comprobar al empezar la ola 0 contra `docs/plan/fase-7c.md` («Condición de cierre de la 7c») y `Temp/win/appcore-gap-audit.md`; el commit `894319e` cerró parte.

| Id | Qué | Ola | Tipo | Estado |
| --- | --- | --- | --- | --- |
| B1 | Separador de guitarras en Windows (`guitarSplitter`) | 2 | núcleo | a comprobar |
| B2 | Cambio de carpeta de proyectos en caliente (`Library.relocate`) | 1 | núcleo | a comprobar |
| B3 | Primer arranque: proponer y crear `~/Music/ToneForge` | 1 | núcleo | resuelto (83f61a5): `app.info.proposedProjectsFolder` por plataforma; falta comprobar `URL.path` en Windows |
| B4 | Fotos de artista por `AppCore` | 1 | núcleo | a comprobar |
| B6 | Cierre ordenado (`terminateAll`, `flush`) | 0 | núcleo | a comprobar |
| A1 | Cámaras en Ajustes del Mac por `AppCore` (`resolvedCameras`) | 3 | núcleo | abierto |
| M1 | Hoja «Encuadre» en el Mac (`takeFrame` tenía `nil`; `MontageServices.swift:73-78` ya tiene rama Mac) | 4 | núcleo, vídeo | resuelto en código (`a5f9eb6`); pendiente de que Jorge compruebe `framingFrame` con vídeo real en el Mac |
| R3, M2 | Rendimiento de cámara y vista previa en el Mac | P9 | medida | lo sustituye la prueba 3 de P9 (píxeles crudos) |
| T3 | Guardar fichero y abrir URL desde el anfitrión | 0 | anfitrión Flutter | resuelto en código (b5f880d): `saveFile` y `openURL` por `hostRequest`; falta el lado Dart (F1) |
| S4 | Modelos embebidos en `Bundle.main` | 5 | empaquetado | resuelto (98cf9e8, 55e9b24, 6872233, cd7c27a). Windows resuelve `TF_MODELS_DIR` → `<exe>\models\<id>\model.onnx` (btc, basic_pitch, lead_rhythm, adtof, pose; CMake los instala desde `Vendor/models-win`) → `ModelStore`. beat_this se descarga de la release `models-win-v1` (publicada, solo beat_this, MIT con LICENSE). bs_roformer (licencia desconocida) no se publica ni se descarga: se copia a mano a `<exe>\models\bs_roformer\model.onnx` o a `TF_MODELS_DIR`, y si falta el error es `model-missing-local` (args `modelName`, `path`; ARB `error_modelMissingLocal`). Mac: zips de modelos y SoundFont desde `Resources/` por `Tools/flutter/embed-resources.sh` |
| — | Audio y cámara reales del Mac por el puente de `AppCore` | 3 | hardware (Jorge) | abierto |

## Nuevos de la 7f

Vienen del apartado 9 de las fichas de `pantallas/`. La clase sigue [decisiones-interfaz.md](decisiones-interfaz.md), que manda sobre las fichas. Prefijos: L Biblioteca, K Backing, TB Tablatura, GR Grabar, MO Montaje, AJ Ajustes (T, R, S, N y M ya los usan los heredados y N1/N2). Ola: 1 Biblioteca y Ajustes·Biblioteca; 2 Backing y Tablatura; 3 Grabar, visor y Ajustes·Audio/Vídeo; 4 Montaje. Todos en estado `abierto` salvo que se indique. «Ficha» remite al apartado 9 (`b` = `biblioteca-contrato.md`, `k` = `backing-contrato.md`, `t` = `tablatura-contrato.md`, `g` = `grabar-contrato.md`, `m` = `montaje-contrato.md`, `a` = `ajustes.md`).

| Id | Pantalla | Qué | Clase | Ola | Ficha |
| --- | --- | --- | --- | --- | --- |
| N1 | Todas | Textos de error y avisos del núcleo en español: pasar a `{code, message, args}` (`mensajes-nucleo.md`) | hueco claro (decidido, ADR-021, 16) | 1 | ADR-021 |
| N2 | Grabar, Ajustes, Montaje | Canal de píxeles BGRA por FFI en lugar de `frames.*` en JPEG | hueco claro (decidido, ADR-021, 8) | 3 | ADR-021 |
| L1 | Biblioteca | Marcar la mejor toma desde la lista: `record.markBest` exige sesión de Grabar; falta `library.markBest` que avise a Grabar/estudio si el tema está abierto | hueco claro, resuelto (71a46fa) | 1 | b:1 |
| L2 | Biblioteca | Borrar un tema abierto en estudio: `library.trash`/`delete` deben cerrar la sesión y soltar ficheros (en Windows, bloqueo NTFS sin confirmar; lo prueba Jorge) | hueco claro, resuelto (71a46fa); falta comprobar en Windows | 1 | b:2 |
| L3 | Biblioteca | `ProjectSummary` sin `separationError`; falta el campo para el texto del fallo en la lista | hueco claro, resuelto (71a46fa) | 1 | b:3 |
| L6 | Biblioteca | Selección de tema (`backingTarget`): se limpia al borrar y si el id desaparece de `library.list` | interfaz en Dart | 1 | b:6 |
| L7 | Biblioteca | Búsqueda, agrupación por artista y plegado; agrupación en preferencias locales; paridad de plegado y orden con `LibraryGrouping` | interfaz en Dart | 1 | b:7 |
| L11 | Biblioteca | Carátulas y fotos: se leen por ruta de fichero (`Image.file`), no por `mediaBase` (antes «decisión de Jorge») | interfaz en Dart (resuelto) | 1 | b:11 |
| L12 | Biblioteca | Importar: filtrar `wav`/`flac`/`mp3` antes de llamar a `import.file` | interfaz en Dart | 1 | b:12 |
| K2 | Backing | Imán de bordes de sección a acorde y ⌥ a compás: hecho, ola 2. `study.previewSectionEdge {id,start,to,snap?: none\|chord\|bar}` calcula en el núcleo; `study.updateSection` con `snap` usa la regla `SectionEdgeDrag` | hueco claro (resuelto) | 2 | k:D-2 |
| K3 | Backing | Bucle por arrastre con ajuste a acorde o compás: hecho, ola 2. `study.setLoop {start,end,name?,snap?}` ajusta en el núcleo; Flutter manda `name` desde ARB | hueco claro (resuelto) | 2 | k:D-3 |
| K4 | Backing | Monitores de teclado (Espacio, Supr, Esc, ⌥) | interfaz en Dart | 2 | k:D-4 |
| K7 | Backing | Formas de acorde con capo: hecho, ola 2. `study.chordShape {index,capo?}` → `{index,display,capo,shape{frets,baseFret,barre?}}` | hueco claro (resuelto) | 2 | k:D-7 |
| K8 | Backing | Nombre transpuesto y tonalidad mostrada: hecho, ola 2. `analysis.chords[].display/shape`, `analysis.key.display {tonic,mode}`; `study.setKey {shown:{tonic,mode}}` (el núcleo destranspone); `study.analysis` se reemite tras `setTranspose`, `setCapo` y `setKey` | hueco claro (resuelto) | 2 | k:D-8 |
| K9 | Backing | «Sin guitarras» como N `study.setMix`; solo si `kind == "guitar"` | interfaz en Dart | 2 | k:D-9 |
| K12 | Backing | `study.error` eliminado, hecho en la ola 2: los errores van por respuesta | hueco claro (resuelto) | 2 | k:D-12 |
| TB1 | Tablatura | Errores de alphaTab (`webError`): aviso de la pantalla con mensaje genérico y detalle | interfaz en Dart | 2 | t:D1 |
| TB2 | Tablatura | Rehacer: Ctrl+Y además de Ctrl+⇧+Z en Windows; ⇧⌘Z en Mac | interfaz en Dart | 2 | t:D2 |
| TB3 | Tablatura | Cursor: `study.position` (30 Hz) interpolado en un `Ticker`; sin temporizador propio | interfaz en Dart | 2 | t:D3 |
| TB4 | Tablatura | Teclas por tecla lógica y carácter (teclados no US); lo prueba Jorge | interfaz en Dart | 2 | t:D4 |
| TB5 | Tablatura | Etiqueta «Fuente» por clave ARB | interfaz en Dart | 2 | t:D5 |
| TB6 | Tablatura | Exportar `.gp`: Dart abre el diálogo (`file_selector`) y pasa `path` a `tab.export` (antes «decisión de Jorge») | interfaz en Dart (resuelto) | 2 | t:D6 |
| TB7 | Tablatura | Songsterr oculto: sondeo, tope y serialización de cargas los ejecuta el anfitrión; comprobar que el de Flutter cumple los puntos 1-6 del contrato | se mide (requisito de anfitrión) | 2 | t:D7 |
| TB7b | Tablatura | Songsterr oculto sin cancelación: `HostBroker.load` no avisa a Dart si la tarea se cancela, y Dart sigue cargando hasta el tope (30 s). La cola de Dart (una carga a la vez) lo absorbe; el punto 6 del contrato no se cumple del todo. Arreglarlo pediría un `hostRequest` nuevo `cancelLoad` (contrato, no ABI de C). Se deja así (Jorge, 26/11/2026, prueba a mano) | aceptado | prueba a mano | t (M-1) |
| AJ-canales | Ajustes · Audio | Flutter oculta el grupo «Canales» y cada fila cuando su dispositivo (entrada para guitarra, salida para backing) no está conectado; SwiftUI lo mostraba siempre. Los canales se guardan por dispositivo en el núcleo (`AudioSettings.backingByDevice`/`guitarByDevice` en Store, con migración; contadores `outputChannelCount`/`inputChannelCount` en `AudioMethods.swift`). Una entrada de 1 canal ya no ofrece «Entradas 1 y 2» (`AudioController`, `fits`). Commits 6daf31d y 51ee62e | aceptado | prueba a mano (Jorge, 26/11/2026) | a (M-3b) |
| AJ-mono | Ajustes · Audio | Una salida de 1 canal ofrece «Salida 1 · mono» (decisión de Jorge, 26/11/2026): `ChannelPair.mono` (1,1) en Store y mezcla `BackingMono` (L+R)×0,5 en `AudioKit/SignalMath.swift`, aplicada en `HostedRenderer` (Mac) y `PortablePlayback` (WASAPI). SwiftUI no lo tenía. Commit 6daf31d. Pendiente: Jorge lo escucha | aceptado, falta oído | decisión de Jorge | a (M-3d) |
| GR-tope (M-6) | Grabar | Aviso real de tope en los dos medidores de «Tu guitarra» (decisión de Jorge, 26/11/2026). SwiftUI pintaba la cabecera solo en `TF.ok` (RM:78-85) y el vertical con el degradado calculado sobre el relleno (RM:198-207), así que el naranja no avisaba de nada. Flutter: la longitud sigue siendo el RMS (`levels`); el color lo decide el pico (`peakDB` de `audio.levels` sobre los canales `guitarIn`): `accent` cuando el pico ≥ −3 dBFS, mantenido 1 s (`ClipHold` en `features/record/input_meter.dart`); el degradado del vertical se calcula sobre la pista entera (naranja solo por encima de 0,7). El aviso solo se reevalúa al llegar un `audio.levels` | aceptado | prueba a mano | g (M-6) |
| AJ-guitarra (M-7) | Ajustes · Audio | No existe «Sin asignar» para la entrada de guitarra (Jorge, 26/11/2026). SwiftUI y el núcleo admitían `guitarIn` nil y, con la pestaña de Audio abierta, abrían la entrada solo para los medidores. Ahora, con dispositivo de entrada, el núcleo resuelve siempre un canal (`ChannelChoices.resolvedGuitar`: lo guardado para ese dispositivo si cabe; si no, Entrada 1) y lo persiste; `audio.setSettings {guitarIn:null}` → `bad-params`; `guitarChoices` sin «Sin asignar»; fuera la clave `settings_audio_unassigned`. Sin dispositivo de entrada `guitarIn` sigue pudiendo ser null | aceptado | prueba a mano | a (M-7) |
| PC-4 | Pruebas | `FlutterApp/test/flutter_test_config.dart` salta la comparación de goldens fuera de macOS (el render de fuentes difiere en Windows); los goldens se generan y comparan solo en el Mac. Commit 1421aa5 | interfaz en Dart | pasada del PC | PC-4 |
| TB9 | Tablatura | Eventos del lienzo reenviados a `tab.*` con coalescencia en cliente | interfaz en Dart | 2 | t:D9 |
| TB10 | Tablatura | Hecho, ola 2: `tab.open`, `tab.songsterr.accept`, `tab.songsterr.automatic` y `tab.songsterr.setSource` arrancan o reabren la cola de transcripción en el núcleo | hueco claro (resuelto) | 2 | t:D10 |
| TB11 | Tablatura | La hoja de Songsterr se cierra en el cliente tras `accept` y `automatic` | interfaz en Dart | 2 | t:D11 |
| K-SL | Backing | Marca del bucle del tramo: `StudyLoop.span` (bool) en el snapshot; hecho, ola 2 | hueco claro (resuelto) | 2 | k |
| K-TB | Tablatura | `hasNote` en la selección de tablatura y piezas de batería `kick`/`snare`/`hiHat`/`openHiHat`/`tom`/`crash`; hecho, ola 2 | hueco claro (resuelto) | 2 | t |
| K-TAB | Tablatura | `tab.dismissNotices {}` (Dart ya no oculta avisos por texto) y `tab.span {action:clear, keepAnchor:true}`; fixtures Songsterr `working`, `failed` y `searchFailed`; hecho, ola 2 | hueco claro (resuelto) | 2 | t |
| K-CH | Backing | `study.chordVocabulary` (raíces y calidades mostradas, transpuestas), `analysis.chords[].shown`; `study.setChord` acepta `shown:{root,quality}` y destranspone; hecho, ola 2 | hueco claro (resuelto) | 2 | k |
| K-TS | Tablatura | Cabecera y resumen de selección por código: `header {code: meterBpm\|meter, bar, bpm}`, `selection.summary {code: note\|noNote\|drums\|drumsNoHits, bar, beat, string, fret, pieces[]}`; hecho, ola 2 | hueco claro (resuelto) | 2 | t |
| K-KEY | Tablatura | `tab.keyMap {}` → `rules[{key, shift?, ctrl, alt, when: span\|edit\|editDrums\|editNotDrums}]`, la misma tabla que usa `handleKey` en `AppCore`, con test que recorre el mapa y fixtures `tab.keyMap.*`. Flutter debe reclamar teclas de forma síncrona y `tab.key` es asíncrono; antes Dart duplicaba la lista (`tabKeyMapProvider` cacheado, `tab_shortcuts` consulta el mapa); hecho, ola 2 | hueco claro (resuelto) | 2 | t (804ecf1, 8a16efa) |
| K-BT | Tablatura | `tab.score` expone `timing {beats, beatsPerBar, end}` (tiempos de pulso de la partitura). El cursor se colocaba lineal por compás (`TabGrid.swift`, SwiftUI igual) y se desfasaba con pulsos no uniformes. Dart: `TabTiming`, `tab_timing_map.dart` (segundo → `{bar, fraction}`) y `setCursor(bar, fraction)` en el controlador; hecho, ola 2 | hueco claro (resuelto) | 2 | t (7faff28, 7e66155) |
| GR1 | Grabar | `record.setPunch {enabled:true}` debe elegir la mejor toma si no hay toma elegida | hueco claro | 3 | g:G1 |
| GR2 | Grabar | Nivel de guitarra: Dart lo lee de `audio.levels` y llama a `audio.setMeters` al entrar y salir | interfaz en Dart | 3 | g:G2 |
| GR5 | Grabar, visor | Reproductor de vídeo de Flutter en Windows: HEVC y `playbackRate` fino; mensaje de HEVC en Dart | se mide (P9) | 3 | g:G5 |
| GR6 | Grabar | Imán de ±1,5 dB del Master en la vista | interfaz en Dart | 3 | g:G6 |
| GR7 | Visor | Sincronía vídeo-audio sin reloj común; el seguidor en Dart ya no es el plan (decisión 9 enmendada) | se mide (P9) | 3 | g:G7 |
| GR10 | Grabar | `record.pollCamera` aditivo en `AppCore` (`RecordMethods.swift:363`); SwiftUI sondea la cámara cada 2 s en reposo (`RecordController.swift:483`). La interfaz sondea siempre en reposo (`opened && phase == idle`), 1:1 con SwiftUI; el núcleo decide por estado. Decisión de Jorge, 25/11/2026 | núcleo (resuelto) | 3 | `RecordController.swift:483` |
| GR8 | Visor | Audio del visor en el Mac: SwiftUI usa la salida del sistema, `AppCore` la del perfil. Resuelto por robustez: la del perfil en las dos plataformas (un solo camino de audio); Jorge lo comprueba de oído | interfaz en Dart (resuelto) | 3 | g:G8 |
| MO1 | Montaje | Cancelar la exportación: `cancelled` se trata como reposo | interfaz en Dart | 4 | m:D1 |
| MO2 | Montaje | `reveal` debe seleccionar el fichero exportado, no abrir la carpeta (depende de T3 en Windows) | resuelto en código (833541c): selecciona el fichero si la exportación está en `done` y existe; en Windows se usó `explorer.exe /select,` en vez de `SHOpenFolderAndSelectItems` (sin COM ni shell32, igual que `openFolder` con `Process`; robusto y con menos overhead, aceptado por el orquestador); falta comprobarlo en Windows | 4 | m:D2 |
| MO3 | Montaje | Fila «Formato» solo si `export.options.codecs.count > 1` | interfaz en Dart | 4 | m:D3 |
| MO4 | Montaje | Vista previa por píxeles: fps por defecto y sincronía (el canal `montage` ya va a 60 fps) | se mide (P9, prueba 3) | 4 | m:D4 |
| MO5 | Montaje | `audioError` sin mostrar en SwiftUI y sí en la web. Resuelto por fiabilidad: se muestra como aviso bajo la cabecera | interfaz en Dart (resuelto) | 4 | m:D5 |
| MO6 | Montaje | Fotograma de encuadre: `Image.file` con ruta relativa al tema | interfaz en Dart | 4 | m:D6 |
| MO7 | Montaje | «Automática ({parte})»: el snapshot debe traer el id de la parte automática | resuelto en código (833541c): `MontageSnapshot.autoPartId` | 4 | m:D7 |
| MO8 | Montaje | «Finder» / «Explorador»: texto por plataforma en ARB | interfaz en Dart | 4 | m:D8 |
| AJ1 | Ajustes · Vídeo | Cámaras reales del Mac por `AppCore` (`video.cameras` vacío): es A1 | hueco claro | 3 | a:1, A1 |
| AJ2 | Ajustes · Biblioteca | Cambio de carpeta en caliente: `host.chooseFolder` + `library.relocate`, no `host.pickProjectsFolder`; tras mover se queda en Ajustes; es B2 | hueco claro | 1 | a:2, B2 |
| AJ3 | Ajustes · Audio | Cancelar calibración: sin botón; cerrar la hoja con la medida en marcha envía `audio.cancelCalibration` (antes «decisión de Jorge») | interfaz en Dart (resuelto) | 3 | a:3 |
| AJ4 | Ajustes · Audio | Textos del núcleo en español y coma decimal: es N1 (por código y argumentos) | hueco claro (decidido) | 1 | a:4, N1 |
| AJ5 | Ajustes · Vídeo | Previa rotada por Flutter (horario); sin selector de giro en Ajustes | interfaz en Dart | 3 | a:5 |
| AJ6 | Ajustes · Vídeo | Selector de códec oculto si `codecs.length == 1` (Windows) | interfaz en Dart | 3 | a:6 |
| AJ8 | Ajustes · Audio | Tarjeta de salida de la barra lateral deducida de `audio.settings` y `audio.devices` (la implementa la carcasa) | interfaz en Dart | 3 | a:8 |
| FC1 | Grabar, Montaje | `FrameChannel` no da el tamaño del fotograma ni avisa del cambio de `textureId`; `TfVideoSurface` recibe `frameSize` por parámetro | hueco claro | 3, 4 | resolver en Grabar B (ola 3) y Montaje P2 (ola 4) |
| AJ9 | Ajustes · Vídeo | Texto del botón de permisos de cámara en Windows: variante por plataforma en ARB (por analogía con «Finder»/«Explorador»; no lo cita `decisiones-interfaz.md`) | interfaz en Dart | 3 | a:9 |

Abiertos al cerrar la ola 1, para la ola 5 (mensajes del núcleo por código):

| Id | Pantalla | Qué | Clase | Ola | Ficha |
| --- | --- | --- | --- | --- | --- |
| L14 | Biblioteca, importación | `AppCore` no emite `args` en ningún `RPCError`. Dart lee `version`, `name`, `status` y `retryAfter` de `args` (nombres supuestos de `SourceError` y `SpotifySearchError`) y, si faltan, cae a una expresión regular sobre `message`. `LinkFailure` (contrato) no lee `args` | resuelto (c378193, 7f0c3dd): `RPCError` con `args` y Dart traduce por `code` | 5 | N1 |
| L15 | Biblioteca, importación | El aviso genérico de importación sale sin título (`ImportNotice` sin `title`) y las filas fallidas de una lista muestran `error.title` y `error.detail` del núcleo sin traducir por `code` | resuelto (c378193, 7f0c3dd) | 5 | N1 |
| L16 | Biblioteca | Portada de fila: Flutter usa `ProjectSummary.cover`; SwiftUI mira siempre `<carpeta>/source/cover.jpg` (`LibraryView.swift:412-415`). Puede diferir si `cover` falta y el fichero existe | descartado: `cover` = `fileExists` de `source/cover.jpg` (`LibraryMethods.swift:189-197`), coincide con SwiftUI | 5 | b:40 |

Pendiente (menor, sin hacer):

- El user agent de Songsterr está duplicado en Dart (`songsterrPreviewUserAgent`); podría exponerlo el núcleo.
- Avisos, flash y `tab.error` por código (ola 5): hecho (11c7bf1).

Descartados (sin trabajo, constan por si se vuelve a preguntar):

- L4 · `videoCount` solo en `library.project`: Dart la llama al abrir el diálogo de eliminar (`b:4`).
- L5 · Foto de artista como `data:` hasta 2 MB: se mantiene (`b:5`).
- L8 · Duplicados: la alerta del Mac sirve para ficheros y enlaces (`b:8`).
- L9 · Textos de error de enlace y lista: los pone el núcleo (`b:9`).
- L10 · Indicador de lista en la cabecera: ya en `PlaylistSnapshot.indicator` (`b:10`).
- L13 · Cancelar enlace con `link.cancel`/`playlist.cancel`, no `jobs.cancel` (`b:13`).
- K1 · A/B de tomas: código muerto, no se porta (`k:D-1`).
- K5 · `gainDB` del metrónomo: sin interfaz (`k:D-5`).
- K6 · Bucles guardados (`study.open.loops`): sin interfaz (`k:D-6`).
- K10 · Edición de secciones en dos tiempos: ya cubierta por el puente (`k:D-10`).
- K11 · `study.setChord` con `label`: sin impacto (`k:D-11`).
- TB8 · El lienzo no usa SoundFont: no cargarlo en el WebView (`t:D8`).
- TB12 · Métodos sin uso en Windows: informativo (`t:D12`).
- GR3 · `calibrationValid` sale de `audio.*`: nada que añadir (`g:G3`).
- GR4 · Selector de cámara en Grabar: no se añade, la cámara se elige en Ajustes (`g:G4`).
- GR9 · `record.cancel` sin llamadas: no se implementa (`g:G9`).
- AJ7 · Guardado del perfil repartido entre `audio.setSettings` y `video.setSettings`: informativo (`a:7`).
- AJ10 · «Verificando/Instalando» no viene en `models.progress`: informativo (`a:10`).

Montaje D9 (M1) no se repite: ver la fila M1 de los heredados.

## Cierre de la ola 3 (Grabar, visor y Ajustes · Audio/Vídeo)

| Id | Qué | Estado |
| --- | --- | --- |
| GR11 | Motivo de bloqueo por código: `record.state.block` y `audio.*.calibrateBlock` (campo `calibrateBlockMessage`) llevan `CoreMessage {code, message, args}` aditivo junto al texto (commit `4d07d46`; cliente en `core_message.dart`). No existe `audio.recordBlock`: el bloqueo llega solo por `record.state.block` y `calibrateBlock` | resuelto (`4d07d46`) |
| N1b | Textos del núcleo en español que quedan para la ola 5 (decisión de Jorge, 25/11/2026): filas del resultado de calibración (`success.rows`); los 5 errores de Grabar y Ajustes que se muestran con `error.message`; `AudioMethods.swift` 177-181, 367, 370, 376-379 y 409-416; `CameraPreview` 59, 153 y 172. `video.preview.start.failed` mete `\(error)` en `message` | resuelto (c5ed087, 9dbf333, c9d2dbe) |
| GR12 | Un solo códec de vídeo: no se puede fixturear en Mac (el selector oculto de AJ6 solo se prueba con datos de test) | informativo |
| FC1b | `contrato-tipos-c.md` no recogía `takeview.video` ni los campos FC1 `videoWidth`, `videoHeight` y `videoRotation` de `TakeViewSnapshot` | resuelto (contrato actualizado) |
| GR13 | Artista: Grabar lo toma de `library.list`, porque el snapshot de `record` no lo trae. `snapshot.projectId` no se compara con el proyecto pedido (el fixture trae `…0004`) | interfaz en Dart |
| GR14 | `frameChannelProvider(FrameChannelId.x)` es una family en `core` (`123c855` y `6e5ace4` en `fase-7f`); con `--mock` devuelve `null` y no hay fotograma | interfaz en Dart |
| GR15 | El núcleo no entrega el fotograma rotado: Flutter lo gira en `TfVideoSurface` con `rotation: s.videoRotation` (`FlutterApp/lib/features/record/sheets/take_viewer_sheet.dart:185`). Jorge lo validó a mano el 26/11/2026; commit 5fb4a5b | resuelto en el cliente (validado por Jorge) |
| GR16 | Fotograma del visor en pausa. Las tomas cuya composición empieza con una edición vacía (p. ej. 0,0198 s) no daban buffer en t=0, así que se veía negro hasta play. En pausa, seek y poll a `firstImageTime` (`TakeVideoPlayer.swift`, b405d64). Además `tf_texture_create` señala el fotograma que ya tiene el canal (70e27bb), porque Dart crea la textura tras `takeview.open`. Nota: trazas `TF_TRACE_TAKE=1` (`AppCore/TakeTrace.swift`), apagadas por defecto | resuelto en AppCore con test (`TakeViewFrameFlowTests`) |
| GR17 | Arrastre del timeline del visor, petición de Jorge (26/11/2026). Comportamiento nuevo frente a SwiftUI, que hace un seek exacto por cada cambio sin coalescer (`TakeViewer.swift:343`). En Flutter, throttle de 80 ms durante el gesto y seek final exacto (`take_viewer_scrub.dart`, 3d0492d). En el núcleo, los seeks en pausa se coalescen con «el último gana» sin cancelar el que está en vuelo (400573f), unos 6 ms por seek exacto en 1920 HEVC | resuelto, comportamiento nuevo aprobado por Jorge |
| GR18 | Carrera en `VideoConversionEngine.wait(takeId:)` durante el swap del vídeo convertido (`settling[takeId]`, be1ea09). Intermitente de `VideoConversionTests:420`, no reproducido tras el arreglo | resuelto (sin confirmar por reproducción) |
| W3 | Songsterr oculto en Windows: el plugin no tiene sesión sin ventana, así que `SongsterrHost.load` monta un `TfWebView` invisible (1200x800, opacidad 0) en el `Overlay` raíz (`songsterr_overlay_page.dart`, `songsterr_hidden_host.dart`, e0997b2). Diferencias con el Mac y con el contrato del anfitrión: (1) el almacén no es aislado, porque WebView2 admite un solo entorno por proceso: comparte la carpeta userData de la app (`--support-dir/WebView2`) y no se borra al cerrar; (2) no se conoce el estado HTTP del documento principal (`TfWebView` no reenvía `onHttpError`): una respuesta 429/404 no da `httpStatus` sino `readyTimeout` («Songsterr ha cambiado su formato») tras 30 s; (3) los errores de red solo se detectan si nombran la URL pedida; si no, acaba por el tope (`offline`); (4) mientras dura la carga, la entrada ocupa un 1200x800 transparente sobre la esquina del `Overlay`, sin eventos de puntero. Cerrar (1) y (2) exige ampliar `TfWebView`/`PluginWebViewController` (`onHttpError`, limpiar caché) | interfaz en Dart (validado por Jorge en el PC, 27/11/2026) |
| W1 | Windows: los helpers se buscan junto al exe anfitrión (`GetModuleFileNameW(NULL)`) además de `Bundle.main`, y `tools.info` lee deno y ffmpeg en paralelo (`ExternalSources.swift`, 2b624b1; test `ExternalSourcesHelpersTests`) | resuelto en AppCore con test (validado por Jorge en el PC, 27/11/2026) |
| W-2 | En Windows `MediaFoundationCameraProvider` describía (abría) la cámara en cada enumeración (~480 ms con 122 formatos) y Grabar enumeraba en el actor principal en cada snapshot, sondeo y apertura. Ahora `FormatCache` por id e `identities()` barato (~2 ms) (c562ec5) | cerrado, validado por Jorge en el PC (27/11/2026) |
| GR19 | El enlace de la Biblioteca `openTakeViewer` (ola 1) abre ya el visor de la ola 3 con `TakeViewerHost`: título «Toma N · parte», mejor y borrar por `library.markBest`/`library.deleteTake`, 1:1 con `ProjectRecordingsView.swift:92-109` (c24e68d) | interfaz en Dart |

## Cierre de la ola 4 (Montaje)

| Id | Qué | Estado |
| --- | --- | --- |
| MO2, MO7 | Resueltos en código en `833541c` (`MontageSnapshot.autoPartId`; `reveal` selecciona el fichero). Constan en la tabla de arriba | resuelto (`833541c`) |
| MO9 | `montage.seek` no aplica el snapshot de la respuesta: la posición llega por `montage.position` y el cursor no reconstruye el snapshot (envío cada 120 ms más uno final) | interfaz en Dart |
| MO10 | Arrastre de una marca de corte sin ajuste al pulso en vivo: `AppCore` no ofrece `draggedCutTime`, así que el ajuste se aplica al soltar con `moveCut` | resuelto en 8cc6eb1: `AppCore` tiene `montage.snapCut` (solo lectura, = `draggedCutTime`); el timeline lo pide durante el arrastre con una sola petición en vuelo y se aplica la última (`montage_live_query.dart`); al soltar, `moveCut` como antes |
| MO11 | Modo «seguir» de la hoja «Encuadre» sin caja en vivo: no se dibuja la caja durante el seguimiento | resuelto en 8cc6eb1: `AppCore` tiene `montage.framingBox` (solo lectura: caja efectiva con overrides de modo, caja manual, zoom y desplazamiento, sin guardar); la hoja lo pide en follow mientras se arrastra el desplazamiento o se mueve el zoom; el análisis simulado (`MontageSimulation.swift`) trae una trayectoria de 4 claves |
| MO12 | Opciones de fps y de resolución de la exportación: las ofrece el núcleo (`export.options`); la interfaz no añade las suyas. Detalle por concretar: `Temp/flutter/ola4-estado.md` solo lo nombra | aceptado, sin hueco: Flutter usa `export.options` del núcleo (720p, 1080p y 4K; 24, 25, 30, 50 y 60 fps más el valor actual); las dos diferencias con SwiftUI van a favor de Flutter: enseña la resolución guardada aunque no sea de la lista y en Windows solo ofrece H.264 |
| MO13 | `MontagePreviewColumn` y la lista de temas siguen el orden de Biblioteca (título), no el de SwiftUI (`createdAt` descendente). Ver `ref/montaje/DIFERENCIAS.md` | aceptado |
| MO14 | Hoja «Encuadre»: el fotograma se actualiza en vivo al arrastrar «Instante» (una petición en vuelo, gana la última; `montage_live_query.dart`); SwiftUI esperaba a soltar (debounce de 80 ms). Decisión de Jorge, 27/11/2026 | aceptado |

## Cierre de la prueba a mano contra el núcleo real (olas 1-4, 28/11/2026)

Jorge validó en el Mac (vista previa, «Encuadre» en vivo, exportación a −14,1 LUFS) y en el PC x64 (discos D: HDD y C: NVMe, proyecto «El roce» con tomas HEVC originales): conversión HEVC, exportación (4:10,18, H.264 High 14,1 Mb/s, −14,1 LUFS, pico −1,1), «Seguir la guitarra», audio con la HeadRush y arrastre de la vista previa y de «Encuadre» tras 103f84f.

| Id | Qué | Estado |
| --- | --- | --- |
| FC2 | `FrameChannel` con `acquire`/`release` y conteo de usos: el búfer no se reutiliza mientras Dart lo tiene cogido (080b93b) | resuelto (080b93b) |
| MO14b | Encuadre en vivo con caché de imagen por versión (55deb33); recorte del relleno negro de la vista previa de Montaje (267b97e). Validado por Jorge en Mac y PC | resuelto (validado) |
| MO15 | IOSurface en el Mac: `TextureBufferPool` y `MontageServices.bgra` entregan el fotograma sin copia a la textura de Flutter (8e3b484) | resuelto (validado por Jorge en el Mac) |
| MO16 | Puerta de conversión HEVC en todas las partes con vídeo (montaje, encuadre, exportación, visor) y fallos de composición visibles: `MontageController.frameFailureLimit` corta tras N fallos seguidos y avisa en vez de quedarse en negro (8e3b484) | resuelto (8e3b484) |
| W4 | Política HEVC en Windows: se convierte todo códec que no sea H.264 (`codec != .h264`) y, si la sonda no pudo leer el códec, `assumeNeedsWhenUnprobed` asume que hay que convertir (76e1602). La conversión usa cuda + NVENC p2, dos a la vez (741724a); `TF_TRACE_CONVERSION` (`ConversionTrace`) y un banco de fases (d613e07). Validado por Jorge en el PC: 3 tomas en unos segundos | resuelto (validado) |
| W5 | Rendimiento de Montaje en Windows: lector Media Foundation con seek y caché (`tfmf_reader_seek`, `TakePreviewCache`, antes `WindowsTakePreviewCache`; 60b3f14); ahora `TakePreviewCache` es común a Mac y Windows sobre `LoadOnceCache<Value>` (carga única por clave, 1f5c893). Exportación en hilos (`FramePipeline<T>`, `PipelinedFrameSource`, `MontagePreview.sources/compose`, `OutputRing`, `MuxJob` con un lector por parte, un compositor y el escritor; `TF_EXPORT_SERIAL=1` vuelve al camino en serie; f07d863) sobre AVX2 NV12↔BGRA, giro por punteros y `ExportProfile` con las fases wait/alloc/toNV12/lookup (7e3170e; `TF_EXPORT_SCALAR` desactiva AVX2, 14d81bd; `MontageExportBenchTests`): el proyecto de referencia pasa de 136,8 s a 81,9 s en el PC (Mac, unos 44 s), PSNR 45,4 dB. El techo es la contención de memoria del i7-9700K; pasar decodificación y NV12↔BGRA a D3D11 lo bajaría a 40-50 s | resuelto (f07d863); D3D11 abierto como mejora |
| W6 | Escritor H.264 de Windows con perfil High a 14,1 Mb/s (60b3f14) | resuelto (validado por Jorge) |
| N1c | `audioErrorCode`: los avisos de salida de audio van por código (`AudioIOError: LocalizedError`; `AudioErrorText` en `AppCore` con `code`, `openMessage`, `playMessage` y `playRPCError`; campo `audioErrorCode` en `StudyTransport`, `TakeViewSnapshot`, `MontageTransportInfo` y en `args` del `RPCError` `audio-unavailable`; Dart `lib/core/audio_error_text.dart` `audioErrorText` con las claves ARB `audioErrorNotConnected`, `audioErrorSampleRate`, `audioErrorBusy` y `audioErrorUnavailable`). Cierra el «texto en crudo» del error de audio (10617a7) | resuelto (10617a7) |
| MO17 | Coalescencia del arrastre en Montaje: `requestStill` con un solo trabajador que recompone con el último instante; `framingFrame` con `LatestWinsRunner<Value>` por toma y PNG y escritura fuera del `MainActor`; contadores `stillRequests`/`stillRenders`; `ScrubTrace` (`TF_TRACE_SCRUB=1`) y `MontageScrubBenchTests` (con `TF_REAL_SCRUB`). En el PC, vista previa 15/30 composiciones en lugar de 2/30 y ráfaga de 10 fotogramas de «Encuadre» de 5,7 s a 1,3 s (debug) (103f84f) | resuelto (validado por Jorge en el PC) |
| W7 | Vista previa de Montaje en Windows, modo apilado con 3 tomas: va pesada al saltar, porque `MontagePreview.frame` decodifica las partes en serie. Mejora propuesta: decodificar las partes en paralelo con la vista previa en pausa (como `partSource` en la exportación) y, a fondo, decodificación y NV12↔BGRA en D3D11. Otra propuesta sin hacer: fotograma de arrastre de «Encuadre» a 640 px y lectores precalentados | abierto · después de la 7f (decisión de Jorge, 28/11) |

Nota de herramientas del PC (sin commit): `Tools/flutter/pc.sh` con `PC_NO_TURN=1` (sin turno de `pcq`, solo a mano por Jorge) y los pasos `stop`, `review-c` y `review-d`.

## Ola 5 · mensajes por código

Los mensajes del núcleo viajan como `CoreMessage {code, message, args}` y Dart los traduce por ARB. Commits: c378193 y 7f0c3dd (biblioteca, importación, listas, trabajos), c5ed087 y 9dbf333 (grabar, audio, vídeo, ajustes), 11c7bf1 (estudio, tablatura, Songsterr, montaje), c9d2dbe (interrupción y bloqueo de audio).

| Id | Qué | Estado |
| --- | --- | --- |
| O5-1 | Avisos de importación de Songsterr genéricos (`songsterr-warning`): `TabKit` devuelve `String` | aceptado (11c7bf1) |
| O5-2 | `choices[].label` sigue como dato | aceptado |
| O5-3 | Los códigos `not-ready` no distinguen la causa | aceptado |
| O5-4 | `ui-tab-export-failed` es local de Flutter | informativo |
| O5-5 | `TabTrackInfo.error` no se muestra; SwiftUI tampoco lo mostraba (1:1) | informativo |
| O5-6 | El detalle técnico de `describe(error)` en delete, trash y playlist-separate queda como dato en `args` | aceptado |
| O5-7 | `takeview.open` con toma inexistente devuelve `take-no-audio` | aceptado (c5ed087) |
| O5-8 | Los `args` de calibración van redondeados a los decimales mostrados | aceptado (c5ed087) |
| O5-9 | `AudioCalibrationInfo.label` y `AudioCalibrationRow` eliminados: `rows` pasa a `[CoreMessage]` y Dart formatea con `latencyMS` y `date` | aceptado (c5ed087) |
| O5-10 | `audioError: String?` convive con `audioErrorCode` | aceptado |
| O5-11 | Nombres de dispositivos, canales y cámara quedan como datos | aceptado |
| O5-12 | `separationError` persistido con `code` y `args`; los proyectos viejos muestran su texto | aceptado (decisión de Jorge, 28/11; 9dbf333) |
| O5-13 | `audio.settings.calibrateInstructions` eliminado; Dart usa las claves ARB `settings_calibrateInstruction1..3` | resuelto (11c7bf1) |
| O5-14 | `--snapshot` espera al núcleo: `pendingCalls` en `core_client` (excepción a la congelación de `core/`) | resuelto (c9d2dbe) |
| O5-15 | Borrado de las UIs viejas al empezar la ola (decisión de Jorge, 28/11): `App/`, `WinApp`, `Tools/webdev`; recursos a `Resources/` | resuelto (2301e3a) |
| O5-16 | `FrameRelay` JPEG y `mediaBase` fuera de `AppCore` | resuelto (afd4b6f) |
| O5-17 | Test «audio no salta al mover desfase», perdido con `take-sync.js` y repuesto sin JS en la 5.5b | resuelto (c5ed087): `OffsetSheetTests.testOffsetChangeDoesNotTouchCoreAudio` |
| O5-18 | Ajustes · Modelos en Windows: la fila de bs_roformer sigue como descargable y al pulsar da `model-missing-local` | aceptado (decisión de Jorge, 29/11/2026; se revisa en la fase del instalador) |
| O5-19 | `ModelDescriptor.onnxFiles` lista aún bs_roformer y T575 aunque ya no se descargan | informativo (dato muerto) |
| O5-20 | `archiveBytes` de `models.list` en Windows = 701.163.604 (bs_roformer.onnx) frente a 327.743.996 del fixture Mac; Dart no depende | informativo |
| O5-21 | Empaquetado Windows: `AppCoreFFI.dll` + 20 DLL del núcleo (144,4 MB) junto al exe por `TF_CORE_DIR` en CMake; `LoadLibrary` con PATH mínimo OK | resuelto (55e9b24) |
| O5-22 | Empaquetado Mac: `embed-resources.sh` compila y embebe `libAppCoreFFI.dylib` (debug/release, firma ad hoc, `@rpath`); release arm64 autónoma (`EXCLUDED_ARCHS = x86_64`) | resuelto (a1f4bf2) |

## Notas de plataforma

Anfitrión de la 7f en macOS; no son desvíos de núcleo.

- **Snap de rejilla y tira (ola 2):** solo mandan `none`, `chord` o `bar`; el núcleo rechaza `beat` con `bad-params`. La rejilla sin ⌥ ajusta a acorde y con ⌥ a compás, como SwiftUI (f60c6df, 0cf1ad9). `MockCore` acepta parámetros inválidos: los tests de widgets no validan el contrato.
- **Impeller desactivado en macOS** (`FLTEnableImpeller=false`, 7367f34, ffe5b26) hasta que salga el arreglo del crash SIGSEGV en `io.flutter.raster`, `impeller::Canvas::SetupRenderPass` desde `EmbedderExternalViewEmbedder` con platform views (Flutter 3.44.5). Revisar al subir Flutter.
- **`DropTarget` de `desktop_drop`:** `MainFlutterWindow` lo oculta durante los eventos de ratón; su `NSView` tapaba la ventana en `hitTest` y el `WKWebView` no recibía clics (de896fc, 6f23a00).
- **Nada pintado por Flutter encima de un platform view** (bordes de `TfCard` en primer plano, `ClipRRect`): `FlutterMutatorView` mete ese rect en `_hitTestIgnoreRegion` y macOS no entrega el ratón al WebView. Regla: bordes de fondo (`DecoratedBox`) alrededor de los WebViews (529c803, 665ebf9).
- **Teclas dentro del WebView de la partitura:** se reenvían a los atajos con un shim `keydown` (e5611f0, 41b17d2).
- **`tab.html` con `html{overflow-y:scroll}`:** si la barra vertical aparece tras el primer render, el ancho baja y alphaTab vuelve a renderizar encima sin limpiar (partitura doble al arrancar directo en Tablatura) (5ff9ecd).
