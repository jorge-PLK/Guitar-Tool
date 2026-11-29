// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get commonAnchor => '';

  @override
  String get common_accept => 'OK';

  @override
  String get common_cancel => 'Cancel';

  @override
  String get common_delete => 'Delete';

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
  String get shell_navLibrary => 'Library';

  @override
  String get shell_navMontage => 'Montage';

  @override
  String get shell_navRecord => 'Record';

  @override
  String get shell_navSettings => 'Settings';

  @override
  String get shell_navTab => 'Tabs';

  @override
  String get shell_selectedThemeHelp => 'Open the theme page';

  @override
  String shell_selectedThemeLabel(String title) {
    return 'Selected theme: $title';
  }

  @override
  String get shell_deviceConnected => 'Connected';

  @override
  String get shell_deviceNotConnected => 'Not connected';

  @override
  String get shell_deviceDefault => 'Default';

  @override
  String get libraryAnchor => '';

  @override
  String get library_artistsBack => 'Artists';

  @override
  String library_artistTileLabel(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count songs',
      one: '1 song',
    );
    return '$name, $_temp0';
  }

  @override
  String library_artistTrackCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count songs',
      one: '1 song',
    );
    return '$_temp0';
  }

  @override
  String get library_cancel => 'Cancel';

  @override
  String library_cleanConfirm(String bytes) {
    return 'Clean $bytes';
  }

  @override
  String library_cleanMessage(String bytes) {
    return 'Discarded takes and stems taking up $bytes will be deleted. Stems can be generated again.';
  }

  @override
  String get library_cleanTitleAll => 'Clean the whole library';

  @override
  String library_cleanTitle(String title) {
    return 'Clean “$title”';
  }

  @override
  String get library_colSong => 'Song / Artist';

  @override
  String get library_colState => 'State';

  @override
  String get library_colTakes => 'Takes';

  @override
  String get library_deleteButton => 'Delete…';

  @override
  String get library_deleteLabel => 'Delete';

  @override
  String get library_deleteTooltip => 'Delete…';

  @override
  String get library_detailBack => 'Library';

  @override
  String get library_duplicateMessage =>
      'There is already a project with the same audio (same SHA-256) or the same source video. Do you want to open it?';

  @override
  String get library_duplicateOpen => 'Open the existing one';

  @override
  String get library_duplicateTitle => 'This song is already in the library';

  @override
  String get library_editSheetTitle => 'Fix title and artist';

  @override
  String get library_editTooltip => 'Edit title and artist';

  @override
  String get library_emptyBody =>
      'Import a wav, flac or mp3, drag it into this window, or paste a YouTube or Spotify link.';

  @override
  String get library_emptyTitle => 'No songs yet';

  @override
  String get library_errBusy =>
      'The song is busy (being separated or reprocessed).';

  @override
  String get library_errCancel => 'Couldn’t cancel';

  @override
  String get library_errClean => 'Couldn’t clean';

  @override
  String get library_errDelete => 'Couldn’t delete from disk';

  @override
  String get library_errDuplicate => 'That song is already in the library.';

  @override
  String library_errImportFile(String file) {
    return 'Couldn’t import $file';
  }

  @override
  String get library_errOpen => 'Couldn’t open the song';

  @override
  String get library_errProjectNotFound => 'The project isn’t in the folder.';

  @override
  String get library_errSave => 'Couldn’t save the title';

  @override
  String library_errSeparate(String title) {
    return 'Couldn’t separate $title';
  }

  @override
  String get library_errSeparateBar => 'Couldn’t separate';

  @override
  String get library_errTitleEmptyBody => 'The title can’t be empty.';

  @override
  String get library_errTitleEmptyTitle => 'Title missing';

  @override
  String library_errTrashBody(String error) {
    return '$error Nothing was deleted; you still have “Delete from disk”.';
  }

  @override
  String get library_errTrashTitleMac => 'Couldn’t move to Trash';

  @override
  String get library_errTrashTitleWindows => 'Couldn’t move to Recycle Bin';

  @override
  String get library_errUnsafeDeletion =>
      'The song folder is not a valid library project; nothing was deleted.';

  @override
  String get library_errWorkInProgress => 'A separation is running or queued.';

  @override
  String get library_fieldArtist => 'Artist';

  @override
  String get library_fieldTitle => 'Title';

  @override
  String get library_firstRunBody =>
      'Each song lives in its own folder, with its stems, takes and video. You can change it later in Settings.';

  @override
  String get library_firstRunChoose => 'Choose folder…';

  @override
  String library_firstRunProposal(String path) {
    return 'Suggested: $path';
  }

  @override
  String get library_firstRunTitle => 'Choose your project folder';

  @override
  String get library_importAlreadyLatest =>
      'yt-dlp is already the latest version: YouTube has changed something and a fix has to wait. Meanwhile, import the file by hand (Import song > Import file…).';

  @override
  String get library_importButton => 'Import song';

  @override
  String get library_importCancel => 'Cancel';

  @override
  String get library_importCandidatesLabel => 'CANDIDATES ON YOUTUBE';

  @override
  String get library_importChipClose => 'close';

  @override
  String get library_importChipInLibrary => 'In library';

  @override
  String get library_importChipLive => 'live';

  @override
  String get library_importChoose => 'Choose';

  @override
  String get library_importClose => 'Close';

  @override
  String get library_importConverting => 'Converting to WAV…';

  @override
  String get library_importDone => 'Song imported';

  @override
  String get library_importDownloading => 'Downloading audio…';

  @override
  String get library_importFailTitle => 'Couldn’t import';

  @override
  String get library_importFile => 'Import file…';

  @override
  String get library_importGo => 'Import';

  @override
  String get library_importImporting => 'Importing into the library…';

  @override
  String library_importing(String percent) {
    return 'Importing $percent';
  }

  @override
  String get library_importLinkHint => 'Paste a link or search Spotify';

  @override
  String get library_importListenTooltip => 'Listen on Spotify';

  @override
  String get library_importManualAdd => 'Add';

  @override
  String get library_importManualHint => 'https://www.youtube.com/watch?v=…';

  @override
  String get library_importManualLabel =>
      'None look right? Paste a YouTube link';

  @override
  String library_importNoClose(int seconds) {
    return 'No candidate is within $seconds s of the Spotify duration. Choose carefully or paste a YouTube link by hand.';
  }

  @override
  String get library_importNoResults =>
      'The search returned no results. Paste a YouTube link by hand.';

  @override
  String get library_importOpen => 'Open';

  @override
  String get library_importOpenBrowser => 'Open in browser';

  @override
  String get library_importOtherLink => 'Try another link';

  @override
  String get library_importPasteYt => 'Paste a YouTube link';

  @override
  String library_importPossible(String name) {
    return 'You may already have it: $name';
  }

  @override
  String get library_importPreparing => 'Preparing…';

  @override
  String get library_importReadingMeta => 'Reading metadata…';

  @override
  String get library_importRepeatedBody => 'Nothing is searched or downloaded.';

  @override
  String get library_importRepeatedTitle => 'Already in the library';

  @override
  String get library_importRetry => 'Retry';

  @override
  String get library_importSearchingYt => 'Searching YouTube…';

  @override
  String get library_importSlow => 'Usually takes about 9 s.';

  @override
  String library_importSpotifyDuration(String duration) {
    return 'Spotify: $duration';
  }

  @override
  String library_importSpotifyNone(String query) {
    return 'Spotify found nothing for “$query”';
  }

  @override
  String get library_importSupported =>
      'YouTube video links (youtube.com/watch, youtu.be, music.youtube.com) and Spotify song links (open.spotify.com/track or spotify:track) are supported, as well as YouTube playlists (youtube.com/playlist) and Spotify playlists or albums (open.spotify.com/playlist, open.spotify.com/album). Episodes are not.';

  @override
  String get library_importTitleEmpty => 'Import song';

  @override
  String get library_importTitleLink => 'Import from link';

  @override
  String get library_importTitleList => 'Import playlist';

  @override
  String get library_importUpdateRetry => 'Update and retry';

  @override
  String get library_importUpdating => 'Updating yt-dlp…';

  @override
  String get library_importVideoLabel => 'VIDEO TO IMPORT';

  @override
  String get library_infoDuration => 'Duration';

  @override
  String get library_infoRate => 'Rate';

  @override
  String get library_infoState => 'State';

  @override
  String get library_menuCancelSeparation => 'Cancel separation';

  @override
  String get library_menuClean => 'Clean…';

  @override
  String get library_menuDelete => 'Delete…';

  @override
  String get library_menuRevealMac => 'Show in Finder';

  @override
  String get library_menuRevealWindows => 'Show in File Explorer';

  @override
  String get library_menuSeparate => 'Separate again';

  @override
  String get library_noArtist => 'No artist';

  @override
  String library_noMatch(String query) {
    return 'No song matches “$query”';
  }

  @override
  String get library_noticeTitle => 'Notice';

  @override
  String get library_noticeOk => 'OK';

  @override
  String get library_openInBacking => 'Open in Backing track';

  @override
  String get library_playlistIndicatorTooltip => 'View the playlist import';

  @override
  String get library_plCancel => 'Cancel';

  @override
  String get library_plCancelledTitle =>
      'Queue cancelled: what’s already imported is kept.';

  @override
  String get library_plCap =>
      'Spotify returns at most 100 songs per playlist, so this one may be cut short. If songs are missing, import them from their link.';

  @override
  String get library_plChipDoubtful => 'doubtful';

  @override
  String get library_plChipMaybe => 'You may already have it';

  @override
  String library_plChoiceFailed(String title) {
    return 'Search failed: $title';
  }

  @override
  String get library_plChoiceNoResults => 'No results: skip';

  @override
  String get library_plChoicePending => 'Not searched';

  @override
  String get library_plChoicePick => 'Pick a candidate…';

  @override
  String get library_plChoiceSkipped => 'Skipped';

  @override
  String get library_plCloseTooltip =>
      'The queue keeps running in the background';

  @override
  String get library_plConverting => 'Converting…';

  @override
  String get library_plDefaultName => 'Playlist';

  @override
  String get library_plDoneTitle => 'Import finished';

  @override
  String library_plDownload(int n) {
    return 'Download and process ($n)';
  }

  @override
  String get library_plDownloading => 'Downloading…';

  @override
  String library_plDownloadingPercent(String percent) {
    return 'Downloading $percent';
  }

  @override
  String get library_plFailedHeader => 'FAILED';

  @override
  String get library_plIndCancelled => 'Import cancelled';

  @override
  String get library_plIndFinished => 'Import finished';

  @override
  String library_plIndImporting(int n, int total) {
    return 'Importing $n of $total';
  }

  @override
  String get library_plIndLoading => 'Reading the playlist…';

  @override
  String library_plIndSearching(int n, int total) {
    return 'Searching $n of $total';
  }

  @override
  String get library_plIndStopped => 'Import stopped';

  @override
  String library_plInLibrarySuffix(String label) {
    return '$label · In library';
  }

  @override
  String get library_plKeepSearching => 'Keep searching';

  @override
  String get library_plLatestKept =>
      'yt-dlp is already the latest version: YouTube has changed something and a fix has to wait. What’s already imported is kept.';

  @override
  String library_plMaybeTooltip(String title) {
    return 'Similar to: $title';
  }

  @override
  String get library_plNothingYet =>
      'Nothing is downloaded yet: you can review the candidates afterwards.';

  @override
  String library_plOpenExisting(String title) {
    return 'Open “$title” in the library';
  }

  @override
  String get library_plQImported => 'Imported';

  @override
  String get library_plQInLibrary => 'In library';

  @override
  String get library_plQQueued => 'Queued';

  @override
  String get library_plQSkipped => 'Skipped';

  @override
  String library_plQueueCount(int done, int total) {
    return '$done of $total songs';
  }

  @override
  String get library_plQueueStopped => 'Queue stopped';

  @override
  String get library_plQueueTitle => 'Downloading, importing and separating';

  @override
  String get library_plRateLimitedHint =>
      'It won’t retry on its own: resume when you like.';

  @override
  String get library_plResume => 'Resume';

  @override
  String library_plResumeN(int n) {
    return 'Resume ($n)';
  }

  @override
  String library_plRetryFailed(int n) {
    return 'Retry failed ($n)';
  }

  @override
  String get library_plReviewBanner =>
      'Review the suggestions: nothing is downloaded until you press “Download and process”. “Doubtful” songs have no suggestion: pick one or they are skipped.';

  @override
  String library_plReviewSummary(int proposed, int doubtful, int skipped) {
    return '$proposed with a candidate · $doubtful doubtful · $skipped skipped';
  }

  @override
  String library_plSearch(int n) {
    return 'Search on YouTube ($n)';
  }

  @override
  String get library_plSearchingAll => 'Searching each song on YouTube';

  @override
  String library_plSearchingN(int n, int total) {
    return 'Searching $n of $total';
  }

  @override
  String get library_plSelectAll => 'Select all';

  @override
  String get library_plSelectNone => 'None';

  @override
  String get library_plSeparatingNote =>
      'Imported songs are being separated into stems; you’ll see progress in the Library.';

  @override
  String get library_plSkipItem => 'Skip this song';

  @override
  String get library_plStatFailed => 'Failed';

  @override
  String get library_plStatImported => 'Imported';

  @override
  String get library_plStatInLibrary => 'Already in library';

  @override
  String get library_plStatSkipped => 'Skipped';

  @override
  String library_plSummary(int total, int selected) {
    return '$total songs · $selected selected';
  }

  @override
  String library_plSummaryInLibrary(int n) {
    return ' · $n already in the library';
  }

  @override
  String get library_plUpdateRetry => 'Update and retry';

  @override
  String get library_plUpdating => 'Updating…';

  @override
  String get library_recordingsNone => 'This song has no recorded takes yet.';

  @override
  String get library_recordingsTitle => 'Recordings';

  @override
  String get library_revealButtonMac => 'Show in Finder';

  @override
  String get library_revealButtonWindows => 'Show in File Explorer';

  @override
  String get library_revealTooltipMac => 'Show in Finder';

  @override
  String get library_revealTooltipWindows => 'Show in File Explorer';

  @override
  String get library_save => 'Save';

  @override
  String get library_searchClear => 'Clear search';

  @override
  String get library_searchHint => 'Search song or artist';

  @override
  String get library_srcAgeRestrictedDetail =>
      'Age-restricted video: it can’t be downloaded without an account.';

  @override
  String get library_srcAgeRestrictedTitle => 'Age-restricted video';

  @override
  String get library_srcCancelledTitle => 'Cancelled';

  @override
  String get library_srcChecksumDetail =>
      'The SHA-256 checksum of the downloaded yt-dlp doesn’t match. Nothing was installed.';

  @override
  String get library_srcChecksumTitle => 'Update rejected';

  @override
  String get library_srcExtractorBrokenDetail =>
      'YouTube changed something and yt-dlp can’t read it.';

  @override
  String get library_srcExtractorBrokenTitle => 'yt-dlp may be out of date';

  @override
  String library_srcExtractorBrokenTitleVersion(String version) {
    return 'yt-dlp may be out of date (version $version)';
  }

  @override
  String get library_srcFfmpegFailedTitle => 'Conversion failed';

  @override
  String library_srcHelperMissingDetail(String name) {
    return '“$name” was not found inside the app. Reinstall ToneForge.';
  }

  @override
  String get library_srcHelperMissingTitle => 'A component is missing';

  @override
  String library_srcHttpStatusDetail(int code) {
    return 'The server responded with code $code.';
  }

  @override
  String get library_srcHttpStatusTitle => 'Unexpected response';

  @override
  String get library_srcLaunchFailedTitle => 'Couldn’t start the process';

  @override
  String get library_srcNoAudioFormatDetail =>
      'This video doesn’t offer downloadable audio.';

  @override
  String get library_srcNoAudioFormatTitle => 'No downloadable audio';

  @override
  String get library_srcNoAudioProducedDetail =>
      'yt-dlp finished but left no audio file.';

  @override
  String get library_srcNoAudioProducedTitle => 'No audio';

  @override
  String get library_srcOfflineDetail =>
      'Couldn’t connect. Check your network and try again.';

  @override
  String get library_srcOfflineTitle => 'No connection';

  @override
  String get library_srcPrivateDetail => 'This video is private.';

  @override
  String get library_srcPrivateTitle => 'Private video';

  @override
  String get library_srcRateLimitedDetail =>
      'YouTube has limited requests; wait a few minutes and try again.';

  @override
  String get library_srcRateLimitedTitle => 'YouTube has limited requests';

  @override
  String get library_srcRegionDetail =>
      'This video isn’t available in your country.';

  @override
  String get library_srcRegionTitle => 'Not available in your region';

  @override
  String get library_srcRemovedDetail =>
      'This video has been removed or is no longer available.';

  @override
  String get library_srcRemovedTitle => 'Video unavailable';

  @override
  String get library_spotifyBadResponse =>
      'Spotify returned an unexpected response';

  @override
  String get library_spotifyMissingCredentials =>
      'Spotify search unavailable: the key (.env) is missing';

  @override
  String get library_spotifyOffline => 'No connection to Spotify';

  @override
  String library_spotifyRateLimited(int seconds) {
    return 'Spotify asks to wait $seconds s';
  }

  @override
  String get library_spotifyRejected => 'Spotify rejected the key';

  @override
  String get library_srcSpotifyUnreadableDetail =>
      'Paste a YouTube link for the song instead.';

  @override
  String get library_srcSpotifyUnreadableTitle =>
      'Couldn’t read the Spotify data';

  @override
  String get library_srcTimedOutDetail =>
      'The server is taking too long to respond. Try again.';

  @override
  String get library_srcTimedOutTitle => 'Timed out';

  @override
  String get library_srcUnsupportedTitle => 'Link not supported';

  @override
  String get library_srcUpdateFailedTitle => 'Couldn’t update yt-dlp';

  @override
  String get library_stateDetailDone => 'Separated';

  @override
  String library_stateDetailFailed(String message) {
    return 'Error: $message';
  }

  @override
  String get library_stateDetailFailedUnknown => 'unknown';

  @override
  String get library_stateDetailImported => 'Imported';

  @override
  String get library_stateDetailQueued => 'Queued';

  @override
  String get library_stateDetailRunning => 'Separating';

  @override
  String get library_stateDone => 'Separated';

  @override
  String get library_stateFailed => 'Error';

  @override
  String get library_stateFailedUnknown => 'Unknown error';

  @override
  String get library_stateImported => 'Imported';

  @override
  String get library_stateQueued => 'Queued';

  @override
  String library_stateRunning(String percent) {
    return 'Separating $percent';
  }

  @override
  String get library_stemEmpty => 'empty';

  @override
  String get library_stemsNone => 'No stems yet.';

  @override
  String get library_stemsTitle => 'Stems';

  @override
  String get library_subtitle => 'Your songs.';

  @override
  String get library_swapTooltip => 'Swap title and artist';

  @override
  String get library_takeBest => 'Best take';

  @override
  String library_takeBestError(String error) {
    return 'Couldn’t mark the take as best ($error).';
  }

  @override
  String get library_takeDelete => 'Delete';

  @override
  String library_takeDeleteConfirm(String label) {
    return 'Delete $label';
  }

  @override
  String library_takeDeleteError(String error) {
    return 'Couldn’t delete the take ($error).';
  }

  @override
  String get library_takeDeleteMessage =>
      'Its folder (audio and video) will be deleted. This can’t be undone.';

  @override
  String get library_takeDeleteTitle => 'Delete take?';

  @override
  String library_takeLabel(int n, String part) {
    return 'Take $n · $part';
  }

  @override
  String get library_takeNoDuration => '–';

  @override
  String get library_takeNoVideo => 'No video';

  @override
  String library_takeNumber(int n) {
    return 'Take $n';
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
  String get library_takeView => 'View take';

  @override
  String get library_takeWithVideo => 'With video';

  @override
  String get library_title => 'Library';

  @override
  String library_trashContentsStems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count stems',
      one: '1 stem',
      zero: 'its stems',
    );
    return '$_temp0';
  }

  @override
  String library_trashContentsTakes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count takes',
      one: '1 take',
    );
    return '$_temp0';
  }

  @override
  String library_trashContentsVideos(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count videos',
      one: '1 video',
    );
    return '$_temp0';
  }

  @override
  String get library_trashDelete => 'Delete from disk';

  @override
  String library_trashMessageMac(String contents) {
    return 'It goes with the song: $contents. If it is being separated or open in Backing, it is stopped first.\nDelete from disk can’t be undone. The Trash keeps the folder until you empty it.';
  }

  @override
  String library_trashMessageWindows(String contents) {
    return 'It goes with the song: $contents. If it is being separated or open in Backing, it is stopped first.\nDelete from disk can’t be undone. The Recycle Bin keeps the folder until you empty it.';
  }

  @override
  String library_trashTitle(String title) {
    return 'Delete “$title”?';
  }

  @override
  String get library_trashToBinMac => 'Move to Trash';

  @override
  String get library_trashToBinWindows => 'Move to Recycle Bin';

  @override
  String get library_viewArtists => 'Artists';

  @override
  String get library_viewLabel => 'View';

  @override
  String get library_viewSongs => 'Songs';

  @override
  String get backingAnchor => '';

  @override
  String backing_analysisFailed(String message) {
    return 'Could not analyze: $message';
  }

  @override
  String get backing_analysisMissing => 'No chord or beat analysis yet.';

  @override
  String get backing_analyze => 'Analyze';

  @override
  String get backing_analyzing =>
      'Analyzing chords and beat… You can play in the meantime.';

  @override
  String get backing_apply => 'Apply';

  @override
  String get backing_applyTooltip =>
      'Saves the sections. The guitar tracks are rebuilt in the background, only if the solos change';

  @override
  String backing_barLabel(int number) {
    return 'bar $number';
  }

  @override
  String backing_bpm(int bpm) {
    return '$bpm BPM';
  }

  @override
  String get backing_capo => 'Virtual capo';

  @override
  String backing_capoFret(int n) {
    return 'Fret $n';
  }

  @override
  String get backing_capoNone => 'No capo';

  @override
  String backing_capoShown(int fret) {
    return 'Capo $fret';
  }

  @override
  String backing_cents(int n) {
    return '$n cents';
  }

  @override
  String get backing_channelNameField => 'Name';

  @override
  String get backing_channelRenameMenu => 'Rename…';

  @override
  String get backing_channelRenameTooltip => 'Double-click to rename';

  @override
  String get backing_chooserEmpty =>
      'No separated themes yet. Import one and separate it in the library.';

  @override
  String get backing_chooserPick => 'Pick a theme';

  @override
  String get backing_chordDiagramA11y => 'Chord diagram';

  @override
  String get backing_chordMajor => 'major';

  @override
  String get backing_chordNone => 'N (no chord)';

  @override
  String get backing_chordRemoveOverride => 'Remove correction';

  @override
  String get backing_chords => 'Chords';

  @override
  String get backing_chordsAfterAnalysis =>
      'Chords will appear when the analysis finishes.';

  @override
  String get backing_chordSheetTitle => 'Chord';

  @override
  String get backing_chordSplit => 'Split here';

  @override
  String get backing_chordSplitTooltip =>
      'Splits the span at the beat closest to the playback cursor';

  @override
  String backing_clearOverrides(int count) {
    return 'Remove all ($count)';
  }

  @override
  String get backing_clearOverridesTooltip =>
      'Removes all chord corrections for this theme';

  @override
  String get backing_collapse => 'Collapse';

  @override
  String get backing_collapseA11y => 'Collapse chords';

  @override
  String backing_dbValue(double value) {
    final intl.NumberFormat valueNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String valueString = valueNumberFormat.format(value);

    return '$valueString dB';
  }

  @override
  String get backing_discard => 'Discard';

  @override
  String get backing_discardTooltip => 'Goes back to the saved sections';

  @override
  String get backing_dragHintMac => 'Click: jump · drag: loop (⌥ = bars)';

  @override
  String get backing_dragHintWin => 'Click: jump · drag: loop (Alt = bars)';

  @override
  String get backing_editChords => 'Edit chords';

  @override
  String get backing_editModeHint =>
      'Edit mode: click a chord to change or split it. Loops are not marked.';

  @override
  String backing_errorLoadStems(String error) {
    return 'Could not load the stems ($error).';
  }

  @override
  String backing_errorPlay(String error) {
    return 'Could not play ($error).';
  }

  @override
  String backing_errorSaveGuitarNames(String error) {
    return 'Could not save the names: $error';
  }

  @override
  String backing_errorSaveGuitarOptions(String error) {
    return 'Could not save the options: $error';
  }

  @override
  String backing_errorSaveSections(String error) {
    return 'Could not save the sections: $error';
  }

  @override
  String backing_errorSaveStudy(String error) {
    return 'Could not save the study: $error';
  }

  @override
  String get backing_expand => 'Expand';

  @override
  String get backing_expandA11y => 'Expand chords';

  @override
  String get backing_faderA11y => 'Volume';

  @override
  String get backing_fineTune => 'Fine tuning';

  @override
  String backing_fretLabel(int base) {
    return '${base}fr';
  }

  @override
  String get backing_goToLibrary => 'Go to the library';

  @override
  String get backing_guitarsProcessing => 'Processing guitars…';

  @override
  String get backing_handleEndA11y => 'End edge';

  @override
  String get backing_handleStartA11y => 'Start edge';

  @override
  String get backing_key => 'Key:';

  @override
  String get backing_keyBackToDetected => 'Back to detected';

  @override
  String get backing_keyCorrected => '(corrected)';

  @override
  String backing_keyMajor(String note) {
    return '$note major';
  }

  @override
  String backing_keyMinor(String note) {
    return '$note minor';
  }

  @override
  String backing_keyNote(String tonic) {
    String _temp0 = intl.Intl.selectLogic(tonic, {
      'C': 'C',
      'Cs': 'C#',
      'D': 'D',
      'Ds': 'D#',
      'E': 'E',
      'F': 'F',
      'Fs': 'F#',
      'G': 'G',
      'Gs': 'G#',
      'A': 'A',
      'As': 'A#',
      'B': 'B',
      'other': '$tonic',
    });
    return '$_temp0';
  }

  @override
  String get backing_loopClearA11y => 'Remove loop';

  @override
  String get backing_loopEnd => 'End';

  @override
  String get backing_loopEndTooltip =>
      'Sets the loop end at the current position';

  @override
  String get backing_loopFree => 'free';

  @override
  String backing_loopLabel(String name, String from, String to) {
    return 'Loop: $name · $from–$to';
  }

  @override
  String get backing_loopNameBars => 'bars';

  @override
  String get backing_loopNameChords => 'chords';

  @override
  String backing_loopStartButton(String time) {
    return 'Start $time';
  }

  @override
  String get backing_loopStartTooltip =>
      'Sets the loop start at the current position';

  @override
  String get backing_markSection => 'Mark section';

  @override
  String get backing_markSectionTooltip => 'Marks the loop as a section';

  @override
  String get backing_markSolo => 'Mark as solo';

  @override
  String get backing_markSoloTooltip =>
      'Marks the loop as a solo: its guitars are split when applied';

  @override
  String get backing_master => 'Master';

  @override
  String get backing_menuDeleteSection => 'Delete section';

  @override
  String get backing_menuMarkSolo => 'Mark as solo';

  @override
  String get backing_menuRenameAdjust => 'Rename and adjust…';

  @override
  String get backing_menuUnmarkSolo => 'Remove solo mark';

  @override
  String get backing_metronome => 'Metronome';

  @override
  String get backing_mixer => 'Mixer';

  @override
  String backing_mixerOutput(String device) {
    return 'Output: $device';
  }

  @override
  String backing_muteA11y(String name) {
    return 'Mute $name';
  }

  @override
  String get backing_muted => 'Muted';

  @override
  String get backing_muteLetter => 'M';

  @override
  String backing_nextChord(String name) {
    return 'Next: $name';
  }

  @override
  String get backing_noChordDiagramA11y => 'No diagram';

  @override
  String get backing_noChords => 'No chords detected.';

  @override
  String get backing_noGrid => 'No bar grid yet.';

  @override
  String get backing_notSeparatedBody =>
      'Backing track needs the stems. Separate it from the library and come back.';

  @override
  String get backing_notSeparatedTitle => 'This theme is not separated yet';

  @override
  String get backing_pause => 'Pause';

  @override
  String get backing_play => 'Play';

  @override
  String get backing_positionA11y => 'Position';

  @override
  String backing_positionValueA11y(String time, String duration) {
    return '$time of $duration';
  }

  @override
  String get backing_retry => 'Retry';

  @override
  String backing_sectionA11y(String kind, String name, String from, String to) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'solo': 'Solo',
      'other': 'Section',
    });
    return '$_temp0 $name, $from to $to';
  }

  @override
  String get backing_sectionA11yHint =>
      'Click to edit it; press and hold to loop it';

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
    return '$name$_temp0 · $from–$to · click: edit, hold: loop';
  }

  @override
  String get backing_sectionColor => 'Color';

  @override
  String backing_sectionColorN(int n) {
    return 'Color $n';
  }

  @override
  String get backing_sectionDelete => 'Delete';

  @override
  String get backing_sectionDone => 'Done';

  @override
  String get backing_sectionEnd => 'End';

  @override
  String get backing_sectionListen => 'Listen on loop';

  @override
  String get backing_sectionName => 'Name';

  @override
  String backing_sectionNudgeA11y(String edge, String direction) {
    String _temp0 = intl.Intl.selectLogic(edge, {
      'start': 'Start',
      'other': 'End',
    });
    String _temp1 = intl.Intl.selectLogic(direction, {
      'after': 'later',
      'other': 'earlier',
    });
    return '$_temp0 $_temp1';
  }

  @override
  String get backing_sectionNudgeHintMac => '◀ ▶ move by chord · ⌥ by bar';

  @override
  String get backing_sectionNudgeHintWin => '◀ ▶ move by chord · Alt by bar';

  @override
  String get backing_sectionSheetSection => 'Section';

  @override
  String get backing_sectionSheetSolo => 'Solo';

  @override
  String get backing_sectionSolo => 'Solo';

  @override
  String get backing_sectionSoloOrange => 'Solos are orange';

  @override
  String get backing_sectionStart => 'Start';

  @override
  String get backing_sectionSuggestBridge => 'Bridge';

  @override
  String get backing_sectionSuggestChorus => 'Chorus';

  @override
  String get backing_sectionSuggestEnd => 'Outro';

  @override
  String get backing_sectionSuggestIntro => 'Intro';

  @override
  String get backing_sectionSuggestVerse => 'Verse';

  @override
  String backing_soloA11y(String name) {
    return 'Solo $name';
  }

  @override
  String get backing_soloLetter => 'S';

  @override
  String get backing_stemBass => 'Bass';

  @override
  String get backing_stemDrums => 'Drums';

  @override
  String get backing_stemGuitar => 'Guitar';

  @override
  String get backing_stemOther => 'Other';

  @override
  String get backing_stemPiano => 'Piano';

  @override
  String get backing_stemVocals => 'Vocals';

  @override
  String get backing_stereoSplit => 'Guitars in L and R';

  @override
  String get backing_stereoSplitTooltip =>
      'L = left channel, R = right channel of the guitar track';

  @override
  String get backing_tabButton => 'Tabs';

  @override
  String get backing_tabButtonTooltip => 'Open the tab for this theme';

  @override
  String get backing_tempo => 'Tempo';

  @override
  String get backing_tempoDetected => 'Detected tempo:';

  @override
  String get backing_title => 'Backing track';

  @override
  String get backing_transpose => 'Transpose';

  @override
  String get backing_transposeZero => '0 semitones';

  @override
  String backing_unmuteA11y(String name) {
    return 'Unmute $name';
  }

  @override
  String get backing_withoutGuitars => 'No guitars';

  @override
  String get tabAnchor => '';

  @override
  String get tab_a11yCloseNotice => 'Close notice';

  @override
  String get tab_a11yLengthenNote => 'Lengthen note';

  @override
  String tab_a11yMute(String track) {
    return 'Mute $track';
  }

  @override
  String get tab_a11yPause => 'Pause';

  @override
  String get tab_a11yPlay => 'Play';

  @override
  String get tab_a11yRewind => 'Back to start';

  @override
  String get tab_a11yShortenNote => 'Shorten note';

  @override
  String tab_a11ySolo(String track) {
    return 'Solo $track';
  }

  @override
  String tab_a11yUnmute(String track) {
    return 'Unmute $track';
  }

  @override
  String get tab_addNote => 'Add note';

  @override
  String get tab_chooserEmpty =>
      'No separated themes yet. Import one and separate it in the library.';

  @override
  String get tab_chooserPick => 'Pick a theme';

  @override
  String get tab_choosingAutomatic => 'Transcribe automatically';

  @override
  String get tab_choosingBody =>
      'Songsterr brings community-made tabs; automatic transcription comes from the audio.';

  @override
  String get tab_choosingSongsterr => 'Search Songsterr';

  @override
  String get tab_choosingTitle => 'Choose the tab source';

  @override
  String get tab_confirmAutoAction => 'Switch to automatic';

  @override
  String get tab_confirmAutoBody =>
      'Songsterr tracks and their edits are removed; the others are transcribed from the audio.';

  @override
  String get tab_confirmAutoCancel => 'Cancel';

  @override
  String get tab_confirmAutoTitle => 'Switch to automatic transcription?';

  @override
  String get tab_delete => 'Delete';

  @override
  String get tab_drumKeysHint =>
      'B kick · C snare · H hi-hat · T tom · P crash';

  @override
  String get tab_editFretRange => 'The fret would go out of 0–24.';

  @override
  String get tab_editInvalidDuration => 'That duration does not fit.';

  @override
  String get tab_editInvalidPosition =>
      'That position is not on the track grid.';

  @override
  String get tab_editNoOtherString =>
      'There is no other string in that direction.';

  @override
  String get tab_editNotes => 'Edit notes';

  @override
  String get tab_editNothingSelected => 'Nothing is selected.';

  @override
  String get tab_editNoTieOrigin =>
      'There is no earlier matching note on that string to tie to.';

  @override
  String get tab_editStringOccupied =>
      'There is already a note on that string at that point.';

  @override
  String get tab_editWrongKind => 'That edit does not apply to this track.';

  @override
  String get tab_emptyBody =>
      'This theme has no guitar, bass or drum stems with audio.';

  @override
  String get tab_emptyTitle => 'No tracks to transcribe';

  @override
  String get tab_exportGuitarPro => 'Export to Guitar Pro';

  @override
  String get tab_failedTitle => 'Could not transcribe';

  @override
  String tab_flashExportFailed(String error) {
    return 'Could not export: $error';
  }

  @override
  String get tab_flashNoHits => 'No hits selected.';

  @override
  String get tab_flashNoNote => 'No note selected.';

  @override
  String get tab_flashNoSoundfont =>
      'The alphaTab soundfont is missing from the app.';

  @override
  String tab_flashRetuned(int n, String dropped) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n notes moved one octave',
      one: '1 note moved one octave',
    );
    return '$_temp0 and $dropped removed for not fitting the tuning.';
  }

  @override
  String tab_flashSaveFailed(String error) {
    return 'Could not save the tab: $error';
  }

  @override
  String tab_flashSaved(String file) {
    return 'Saved $file.';
  }

  @override
  String tab_flashSynthFailed(String error) {
    return 'Could not synthesize the track: $error';
  }

  @override
  String get tab_footerAutomatic =>
      'Automatic transcription · review and fix if needed';

  @override
  String get tab_footerSongsterr => 'Songsterr tab · review and fix if needed';

  @override
  String tab_headerSummary(String bar, int bpm) {
    return '$bar · $bpm BPM';
  }

  @override
  String get tab_issueFormatChanged => 'Songsterr has changed its format.';

  @override
  String tab_issueHttp(int code) {
    return 'Songsterr responded with error $code.';
  }

  @override
  String get tab_issueInvalidLink => 'That link is not from Songsterr.';

  @override
  String get tab_issueNoResults => 'Not on Songsterr.';

  @override
  String get tab_issueOffline =>
      'Could not connect to Songsterr. Check your connection.';

  @override
  String get tab_issueRateLimited =>
      'Songsterr is limiting requests. Wait a bit and try again.';

  @override
  String get tab_keysHintMac =>
      'Digits: fret · ↑ ↓: string · ← →: move · +/−: duration · ⌘Z undo';

  @override
  String get tab_keysHintWin =>
      'Digits: fret · ↑ ↓: string · ← →: move · +/−: duration · Ctrl+Z undo';

  @override
  String get tab_listenLabel => 'Listen';

  @override
  String get tab_listenMixed => 'Mixed';

  @override
  String get tab_listenStems => 'Stems';

  @override
  String get tab_listenTrack => 'Listen to transcription';

  @override
  String get tab_listenTranscription => 'Transcription';

  @override
  String get tab_loop => 'Loop';

  @override
  String tab_loopActive(String name, String from, String to) {
    return 'Loop: $name · $from–$to';
  }

  @override
  String tab_loopBar(int n) {
    return 'Bar $n';
  }

  @override
  String tab_loopBarName(int n) {
    return 'bar $n';
  }

  @override
  String get tab_loopFree => 'free';

  @override
  String get tab_loopNone => 'No loop';

  @override
  String get tab_loopSelection => 'Selection';

  @override
  String get tab_metronome => 'Metronome';

  @override
  String tab_noticeAnd(String a, String b) {
    return '$a and $b';
  }

  @override
  String tab_noticeDropped(String dropped) {
    return '$dropped removed for not fitting the strings';
  }

  @override
  String tab_noticeRedone(String tracks) {
    return 'Redone: $tracks. Their audio changed, so the edits on those tracks were lost.';
  }

  @override
  String tab_noticeShifted(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other:
          '$n notes outside the tuning range were moved up or down an octave',
      one: '1 note outside the tuning range was moved up or down an octave',
    );
    return '$_temp0';
  }

  @override
  String tab_noticeTranscription(String parts) {
    return 'Transcription: $parts.';
  }

  @override
  String get tab_pieceCrash => 'crash';

  @override
  String get tab_pieceHiHat => 'hi-hat';

  @override
  String get tab_pieceKick => 'kick';

  @override
  String get tab_pieceOpenHiHat => 'open hi-hat';

  @override
  String get tab_pieceSnare => 'snare';

  @override
  String get tab_pieceTom => 'tom';

  @override
  String get tab_redo => 'Redo';

  @override
  String tab_selectionDrums(String place, String pieces) {
    return '$place · $pieces';
  }

  @override
  String get tab_selectionNoHits => 'no hits';

  @override
  String tab_selectionNote(String place, int string, int fret) {
    return '$place · string $string, fret $fret';
  }

  @override
  String tab_selectionNoNote(String place, int string) {
    return '$place · string $string, no note';
  }

  @override
  String tab_selectionPlace(int bar, int beat) {
    return 'Bar $bar, beat $beat';
  }

  @override
  String get tab_sheetAccept => 'OK';

  @override
  String get tab_sheetAllAutomatic => 'All automatic';

  @override
  String get tab_sheetAutomatic => 'Transcribe automatically';

  @override
  String get tab_sheetBack => 'Back';

  @override
  String get tab_sheetBackShort => 'Back';

  @override
  String get tab_sheetCancel => 'Cancel';

  @override
  String tab_sheetChoiceLabel(String name, int percent) {
    return '$name ($percent %)';
  }

  @override
  String get tab_sheetClose => 'Close';

  @override
  String get tab_sheetConfidenceUnmeasured => 'not measured';

  @override
  String tab_sheetExtraTracks(String names) {
    return 'Extra tracks, no stem: $names. They go into the tab and the .gp file and only play with “Listen to transcription”.';
  }

  @override
  String get tab_sheetLinkHint => 'Or paste a Songsterr link';

  @override
  String get tab_sheetNoSolos =>
      'Automatic transcription (the theme has no solo sections)';

  @override
  String get tab_sheetOtherResults => 'Other results';

  @override
  String get tab_sheetPairingHelp =>
      'Which Songsterr track goes with each stem. Confidence is the similarity measured against the audio.';

  @override
  String get tab_sheetPickAutomatic => 'Automatic transcription';

  @override
  String get tab_sheetPreview => 'Preview';

  @override
  String get tab_sheetReadingTracks => 'Reading the tracks…';

  @override
  String get tab_sheetRetry => 'Retry';

  @override
  String tab_sheetSearch(String query) {
    return 'Search: $query';
  }

  @override
  String get tab_sheetSearching => 'Searching Songsterr…';

  @override
  String get tab_sheetSoloNone => 'None';

  @override
  String tab_sheetSoloRow(int n, String time) {
    return 'Solo $n ($time)';
  }

  @override
  String get tab_sheetSuggestAuto =>
      'You can transcribe the theme automatically.';

  @override
  String get tab_sheetTitle => 'Songsterr tab';

  @override
  String get tab_sheetUseLink => 'Use link';

  @override
  String get tab_sheetUseThis => 'Use this one';

  @override
  String get tab_sheetWorkingDownload => 'Downloading Songsterr tracks…';

  @override
  String get tab_sheetWorkingRead => 'Reading Songsterr…';

  @override
  String get tab_sourceAutomatic => 'Automatic transcription';

  @override
  String get tab_sourceChangePairing => 'Change pairing…';

  @override
  String tab_sourceMenu(String source) {
    return 'Source: $source';
  }

  @override
  String get tab_sourceNone => 'Not chosen';

  @override
  String get tab_sourceSongsterr => 'Songsterr';

  @override
  String get tab_sourceSongsterrSearch => 'Search Songsterr…';

  @override
  String get tab_synthFailedSoundfont =>
      'The soundfont is missing from the app';

  @override
  String tab_synthProgress(int done, int total) {
    return 'Synthesizing $done/$total…';
  }

  @override
  String get tab_synthRendering => 'Synthesizing…';

  @override
  String get tab_tempo => 'Tempo';

  @override
  String get tab_title => 'Tabs';

  @override
  String get tab_trackMuteLetter => 'M';

  @override
  String get tab_trackSoloLetter => 'S';

  @override
  String get tab_tuning => 'Tuning';

  @override
  String get tab_tuningCustom => 'Custom';

  @override
  String get tab_tuningDropD => 'Drop D';

  @override
  String get tab_tuningHalfDown => 'Half step down';

  @override
  String get tab_tuningStandard => 'Standard';

  @override
  String get tab_tuningWholeDown => 'Whole step down';

  @override
  String get tab_undo => 'Undo';

  @override
  String get tab_waitingAction => 'Analyze';

  @override
  String get tab_waitingBody =>
      'Tabs need the bars and beats from the analysis. You can start it from Backing track.';

  @override
  String get tab_waitingTitle => 'Waiting for the theme analysis';

  @override
  String get tab_webError => 'The tablature could not be displayed.';

  @override
  String get tab_workingBody =>
      'The first time takes a while. Work done is saved track by track.';

  @override
  String get tab_workingTitle => 'Transcribing…';

  @override
  String get recordAnchor => '';

  @override
  String get record_addPart => 'Add part';

  @override
  String get record_addPartAdd => 'Add';

  @override
  String get record_addPartName => 'Part name';

  @override
  String get record_addPartNone => 'None (added part)';

  @override
  String get record_addPartReplaces => 'Guitar it replaces';

  @override
  String get record_addPartTitle => 'Add part';

  @override
  String get record_blockMarkPunch =>
      'Mark the punch-in start and end on the timeline.';

  @override
  String get record_blockPickPart => 'Choose a part.';

  @override
  String get record_blockPickTake => 'Choose the take to punch in on.';

  @override
  String record_cameraAudioOnly(String message) {
    return '$message Only audio will be recorded.';
  }

  @override
  String get record_cameraDenied =>
      'No camera permission: only audio will be recorded. Grant it in System Settings > Privacy > Camera.';

  @override
  String get record_cameraMissing =>
      'The camera chosen in Settings is not connected.';

  @override
  String get record_cameraNone => 'No camera is connected.';

  @override
  String record_cameraOpenFailed(String error) {
    return 'Couldn’t open the camera ($error).';
  }

  @override
  String get record_cameraUnplugged =>
      'The camera was disconnected: only audio will be recorded.';

  @override
  String get record_cancel => 'Cancel';

  @override
  String get record_chooserEmpty =>
      'No separated songs yet. Import one and separate it in the library.';

  @override
  String get record_chooserPick => 'Choose a song';

  @override
  String get record_countIn => '1-bar count-in';

  @override
  String get record_deleteBody =>
      'Its folder (audio and video) is deleted. This can’t be undone.';

  @override
  String get record_deleteConfirm => 'Delete take';

  @override
  String get record_deleteTitle => 'Delete the take?';

  @override
  String get record_durationHelpAuto =>
      'Stops by itself when the section ends, plus the margin';

  @override
  String get record_durationHelpTheme => 'Song length';

  @override
  String record_errDelete(String error) {
    return 'Couldn’t delete the take ($error).';
  }

  @override
  String get record_errDeviceClosed => 'The device is not open.';

  @override
  String record_errPriorTakes(String error) {
    return 'Couldn’t load your earlier takes ($error).';
  }

  @override
  String get record_errPunchTake => 'The punch-in take was not found.';

  @override
  String get record_errSave => 'Couldn’t save the take.';

  @override
  String get record_errStart => 'Couldn’t start recording.';

  @override
  String record_errStems(String error) {
    return 'Couldn’t load the stems ($error).';
  }

  @override
  String record_errTake(String error) {
    return 'Couldn’t record the take ($error).';
  }

  @override
  String get record_faderA11y => 'Volume';

  @override
  String get record_goLibrary => 'Go to library';

  @override
  String get record_goMontage => 'Go to montage';

  @override
  String get record_goMontageHelp => 'Edit your best takes into a video';

  @override
  String get record_headerMulti => 'Multitake';

  @override
  String get record_inputLevelA11y => 'Guitar input level';

  @override
  String get record_inputWord => 'Input';

  @override
  String get record_master => 'Master';

  @override
  String get record_menuBest => 'Mark as best';

  @override
  String get record_menuDelete => 'Delete…';

  @override
  String get record_menuOffset => 'Adjust offset…';

  @override
  String get record_menuPunch => 'Punch-in';

  @override
  String get record_mixerExpand => 'Expand';

  @override
  String get record_mixerExpandA11y => 'Expand the mixer';

  @override
  String get record_mixerFold => 'Collapse';

  @override
  String get record_mixerFoldA11y => 'Collapse the mixer';

  @override
  String record_mixerOutput(String device) {
    return 'Output: $device';
  }

  @override
  String get record_mixerTitle => 'Mixer';

  @override
  String get record_mixer_muteShort => 'M';

  @override
  String get record_mixer_soloShort => 'S';

  @override
  String record_muteA11y(String name) {
    return 'Mute $name';
  }

  @override
  String get record_muted => 'Muted';

  @override
  String get record_notSeparatedBody =>
      'Recording needs the stems. Separate it from the library and come back.';

  @override
  String get record_notSeparatedTitle => 'This song isn’t separated yet';

  @override
  String get record_noticeNoFrames =>
      'No frames arrived from the camera: the take is audio only.';

  @override
  String get record_noticeStopped =>
      'The take was stopped and what was recorded was saved.';

  @override
  String get record_offsetDiscard => 'Discard take';

  @override
  String record_offsetFrameNote(double ms) {
    final intl.NumberFormat msNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String msString = msNumberFormat.format(ms);

    return 'Frame = $msString ms';
  }

  @override
  String get record_offsetHelp =>
      'Press play and move the offset until picture and sound line up (a sharp strum on the strings helps). Positive = the picture arrives late.';

  @override
  String record_offsetLoadError(String error) {
    return 'Couldn’t open the take ($error).';
  }

  @override
  String record_offsetMakeDefault(String camera) {
    return 'Save as this camera’s default offset ($camera)';
  }

  @override
  String get record_offsetMinusFrame => '−1 frame';

  @override
  String get record_offsetMinusMs => '−1 ms';

  @override
  String get record_offsetMsA11y => 'Offset in milliseconds';

  @override
  String get record_offsetPlayPause => 'Play / pause';

  @override
  String get record_offsetPlusFrame => '+1 frame';

  @override
  String get record_offsetPlusMs => '+1 ms';

  @override
  String get record_offsetRestart => 'To the start';

  @override
  String get record_offsetSave => 'Save';

  @override
  String get record_offsetSaveTake => 'Save take';

  @override
  String get record_offsetTitle => 'Adjust offset';

  @override
  String get record_offsetUnit => 'ms';

  @override
  String get record_offsetUnset => 'Camera offset: not set';

  @override
  String record_offsetValue(String ms) {
    return 'Camera offset: $ms ms';
  }

  @override
  String get record_partAdded => 'Part added';

  @override
  String record_partReplaces(String guitar) {
    return 'Replaces: $guitar';
  }

  @override
  String get record_parts => 'Parts';

  @override
  String get record_partsHelp =>
      'Each take plays the backing without that part and with your earlier takes.';

  @override
  String get record_preRoll => 'Pre-roll';

  @override
  String get record_preRoll0 => 'No pre-roll';

  @override
  String get record_preRoll1 => '1 bar';

  @override
  String get record_preRoll2 => '2 bars';

  @override
  String get record_previewNoVideo => 'No video: only audio will be recorded';

  @override
  String record_previewSimulated(String camera) {
    return 'Camera preview · $camera (simulated)';
  }

  @override
  String get record_previewSimulatedName => 'simulated';

  @override
  String get record_punchEntryA11y => 'Punch-in entry';

  @override
  String get record_punchExitA11y => 'Punch-in exit';

  @override
  String get record_punchHelp_mac =>
      'Click to mark the entry and then the exit; drag the markers to move them (⌥ = free, no snapping to the bar).';

  @override
  String get record_punchHelp_win =>
      'Click to mark the entry and then the exit; drag the markers to move them (Alt = free, no snapping to the bar).';

  @override
  String record_punchSummary(String entry, String exit) {
    return 'Entry $entry · Exit $exit';
  }

  @override
  String get record_punchTitle => 'Punch-in';

  @override
  String get record_punchToggle => 'Punch-in';

  @override
  String get record_punchToggleHelp => 'Re-records a section of a take';

  @override
  String get record_recPrefix => 'REC · ';

  @override
  String get record_rotate => 'Rotate';

  @override
  String record_rotateA11y(int degrees) {
    return 'Rotate camera, now $degrees degrees';
  }

  @override
  String record_rotateDegrees(int degrees) {
    return 'Rotate · $degrees°';
  }

  @override
  String get record_rotateHelp =>
      'Rotates this camera’s image 90° clockwise (not re-encoded; applied when viewing and making the montage)';

  @override
  String record_soloA11y(String name) {
    return 'Solo $name';
  }

  @override
  String get record_start => 'Record';

  @override
  String get record_startAt => 'Start at';

  @override
  String get record_startBeginning => 'Beginning';

  @override
  String get record_statusDone => 'Done';

  @override
  String get record_statusPending => 'Pending';

  @override
  String get record_statusRecording => 'Recording';

  @override
  String get record_stemBass => 'Bass';

  @override
  String get record_stemDrums => 'Drums';

  @override
  String get record_stemGuitar => 'Guitar';

  @override
  String get record_stemOther => 'Other';

  @override
  String get record_stemPiano => 'Piano';

  @override
  String get record_stemVocals => 'Vocals';

  @override
  String get record_stop => 'Stop';

  @override
  String get record_stopA11y => 'Stop recording';

  @override
  String record_take(int n) {
    return 'Take $n';
  }

  @override
  String record_takeA11y(int n) {
    return 'Take $n';
  }

  @override
  String record_takeA11yBest(int n) {
    return 'Take $n, best';
  }

  @override
  String record_takeBest(int n) {
    return 'Take $n · best';
  }

  @override
  String record_takePill(int n, String part) {
    return 'Take $n · $part';
  }

  @override
  String get record_title => 'Record';

  @override
  String get record_uncalibrated =>
      'Not calibrated: the take may be off by tens of ms; it will be corrected when you calibrate.';

  @override
  String record_unmuteA11y(String name) {
    return 'Unmute $name';
  }

  @override
  String get record_viewTake => 'View take';

  @override
  String record_viewTakeA11y(int n) {
    return 'View take $n';
  }

  @override
  String record_viewerTitle(int n, String part) {
    return 'Take $n · $part';
  }

  @override
  String get record_yourGuitar => 'Your guitar';

  @override
  String get takeview_backing => 'Backing';

  @override
  String get takeview_backingMuteHelp => 'Mute the backing';

  @override
  String get takeview_backingMuted => 'Backing muted';

  @override
  String get takeview_backingUnmuteHelp => 'Hear the backing';

  @override
  String get takeview_bestChip => '★ best';

  @override
  String get takeview_close => 'Close';

  @override
  String get takeview_delete => 'Delete…';

  @override
  String get takeview_deleteBody =>
      'Its folder (audio and video) is deleted. This can’t be undone.';

  @override
  String get takeview_deleteConfirm => 'Delete take';

  @override
  String get takeview_deleteTitle => 'Delete the take?';

  @override
  String takeview_errInnerAudio(String file) {
    return 'couldn’t read the audio $file';
  }

  @override
  String get takeview_errInnerNoAudio => 'the take has no processed audio';

  @override
  String get takeview_errNoAudio => 'This take has no audio to play.';

  @override
  String takeview_errPrepare(String error) {
    return 'Couldn’t prepare the take ($error).';
  }

  @override
  String get takeview_markBest => 'Mark as best';

  @override
  String get takeview_noVideo => 'No video: audio only';

  @override
  String get takeview_pause => 'Pause';

  @override
  String get takeview_play => 'Play';

  @override
  String get takeview_position => 'Position';

  @override
  String get record_block_busy =>
      'A calibration or a recording is already running.';

  @override
  String get record_block_invalidChannels =>
      'The chosen channels repeat: check Settings · Audio.';

  @override
  String get record_block_inputDisconnected =>
      'The input device is not connected.';

  @override
  String get record_block_loop =>
      'Recording only works without a loop: remove the loop.';

  @override
  String get record_block_noGuitarInput =>
      'Assign the guitar input in Settings · Audio.';

  @override
  String get record_block_noInputDevice =>
      'Choose an input device in Settings · Audio.';

  @override
  String get record_block_noPart => 'Choose a part.';

  @override
  String get record_block_outputDisconnected =>
      'The output device is not connected.';

  @override
  String get record_block_punchNoMarks =>
      'Mark the punch-in start and end on the timeline.';

  @override
  String get record_block_punchNoTake => 'Choose the take to punch in on.';

  @override
  String record_block_rateMismatch(num deviceHz, num workingHz) {
    final intl.NumberFormat deviceHzNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String deviceHzString = deviceHzNumberFormat.format(deviceHz);
    final intl.NumberFormat workingHzNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String workingHzString = workingHzNumberFormat.format(workingHz);

    return 'The device runs at $deviceHzString kHz and the working rate is $workingHzString kHz';
  }

  @override
  String record_block_sessionUnavailable(String detail) {
    return '$detail';
  }

  @override
  String record_block_speed(num rate) {
    return 'Recording only works at 100% speed: set the tempo to 100%.';
  }

  @override
  String get settingsAudioAnchor => '';

  @override
  String settings_audio_backingChoice(String l, String r) {
    return 'Outputs $l and $r · stereo';
  }

  @override
  String get settings_audio_backingOut => 'Backing output';

  @override
  String get settings_audio_block_busy =>
      'A calibration or a recording is already running.';

  @override
  String get settings_audio_block_invalidChannels =>
      'The chosen channels repeat: check Settings · Audio.';

  @override
  String get settings_audio_block_inputDisconnected =>
      'The input device is not connected.';

  @override
  String get settings_audio_block_loop =>
      'Recording only works without a loop: remove the loop.';

  @override
  String get settings_audio_block_noGuitarInput =>
      'Assign the guitar input in Settings · Audio.';

  @override
  String get settings_audio_block_noInputDevice =>
      'Choose an input device in Settings · Audio.';

  @override
  String get settings_audio_block_outputDisconnected =>
      'The output device is not connected.';

  @override
  String settings_audio_block_rateMismatch(num deviceHz, num workingHz) {
    final intl.NumberFormat deviceHzNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String deviceHzString = deviceHzNumberFormat.format(deviceHz);
    final intl.NumberFormat workingHzNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String workingHzString = workingHzNumberFormat.format(workingHz);

    return 'The device runs at $deviceHzString kHz and the working rate is $workingHzString kHz';
  }

  @override
  String settings_audio_block_sessionUnavailable(String detail) {
    return '$detail';
  }

  @override
  String settings_audio_block_speed(num rate) {
    return 'Recording only works at 100% speed: set the tempo to 100%.';
  }

  @override
  String get settings_audio_calibrate => 'Calibrate latency';

  @override
  String settings_audio_calibrated(num ms, String date) {
    final intl.NumberFormat msNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String msString = msNumberFormat.format(ms);

    return 'Calibrated · $msString ms · $date';
  }

  @override
  String get settings_audio_calNote =>
      'A test pulse measures the device\'s round-trip delay.';

  @override
  String get settings_audio_calTitle => 'Calibration';

  @override
  String get settings_audio_channelsNote =>
      'What comes in and goes out on each channel of the device.';

  @override
  String get settings_audio_channelsTitle => 'Channels';

  @override
  String get settings_audio_chosenFallback => 'Chosen device';

  @override
  String settings_audio_deviceDisconnected(String name) {
    return '$name · disconnected';
  }

  @override
  String get settings_audio_deviceNote =>
      'Where the backing plays and where your guitar comes in.';

  @override
  String settings_audio_deviceOption(String name, int channels) {
    return '$name · $channels ch.';
  }

  @override
  String get settings_audio_deviceTitle => 'Device';

  @override
  String get settings_audio_guitarIn => 'Guitar input';

  @override
  String get settings_audio_input => 'Input device';

  @override
  String settings_audio_inputN(int n) {
    return 'Input $n';
  }

  @override
  String settings_audio_inputsNM(int n, int m) {
    return 'Inputs $n and $m';
  }

  @override
  String get settings_audio_latency => 'Latency';

  @override
  String get settings_audio_noInput => 'None';

  @override
  String get settings_audio_output => 'Output device';

  @override
  String get settings_audio_rate => 'Working rate';

  @override
  String settings_audio_rateMismatch(String device, String working) {
    return 'The device is at $device and the working rate is $working';
  }

  @override
  String get settings_audio_rateMismatchHint =>
      'Recording and calibration stay blocked; the backing sounds the same.';

  @override
  String get settings_audio_systemOutput => 'System output';

  @override
  String get settings_audio_uncalibrated => 'Not calibrated';

  @override
  String settings_audio_useRate(String rate) {
    return 'Use $rate as working rate';
  }

  @override
  String get settings_cal_cancel => 'Cancel';

  @override
  String get settings_cal_close => 'Close';

  @override
  String settings_cal_correctedNote(int n) {
    return '$n from this song, done uncalibrated';
  }

  @override
  String get settings_cal_done => 'Calibrated';

  @override
  String get settings_cal_errorTitle => 'Calibration failed';

  @override
  String get settings_cal_noSignalHint =>
      'Check the cable from one output of the device to the guitar input, and that the chosen input is that one. Then retry.';

  @override
  String get settings_cal_noSignalTitle => 'The test signal did not arrive';

  @override
  String get settings_cal_retry => 'Retry';

  @override
  String get settings_cal_rigNone =>
      'no reference channel: the calibrated latency is used as is';

  @override
  String settings_cal_rigNote(num ms) {
    return '$ms ms · will be corrected on each take';
  }

  @override
  String get settings_cal_rowCorrected => 'Corrected takes';

  @override
  String get settings_cal_rowLatency => 'Latency';

  @override
  String get settings_cal_rowRig => 'Rig delay';

  @override
  String get settings_cal_rowSpread => 'Spread';

  @override
  String get settings_cal_running =>
      'Measuring… don\'t touch the guitar or move the cable.';

  @override
  String get settings_cal_saturatedHint =>
      'Lower the device\'s output volume (with a pedalboard, the rig\'s or the output\'s) and retry.';

  @override
  String get settings_cal_saturatedTitle => 'The signal arrived saturated';

  @override
  String get settings_cal_start => 'Start';

  @override
  String get settings_cal_step1 =>
      'Connect one output of the device to its guitar input with a cable.';

  @override
  String get settings_cal_step2 =>
      'With a pedalboard, load an empty rig and lower the output volume: the loop feeds back (input, rig, output, cable, input).';

  @override
  String get settings_cal_step3 =>
      'The test is 10 high beeps over about 5 seconds. It measures the round-trip delay, the offset a take will have against the backing you hear.';

  @override
  String get settings_cal_title => 'Calibrate latency';

  @override
  String get settings_cal_unstableHint =>
      'Load an empty rig or one without delay or reverb, close other audio apps and retry.';

  @override
  String settings_cal_unstableTitle(num ms) {
    return 'The measurements don\'t agree with each other (spread of $ms ms)';
  }

  @override
  String get settingsVideoAnchor => '';

  @override
  String get settings_video_camera => 'Camera';

  @override
  String settings_video_cameraDisconnected(String name) {
    return '$name · disconnected';
  }

  @override
  String get settings_video_cameraTitle => 'Camera';

  @override
  String get settings_video_chosenFallback => 'Chosen camera';

  @override
  String get settings_video_chosenOff => 'The chosen camera is disconnected.';

  @override
  String get settings_video_denied =>
      'ToneForge doesn\'t have permission to use the camera.';

  @override
  String get settings_video_exportNote => 'Can be changed in each mix.';

  @override
  String get settings_video_exportTitle => 'Default export';

  @override
  String get settings_video_format => 'Video format';

  @override
  String get settings_video_fps => 'Frames per second';

  @override
  String settings_video_inUse(String name) {
    return 'In use: $name.';
  }

  @override
  String get settings_video_none => 'No camera is connected.';

  @override
  String get settings_video_offset => 'Default offset for this camera';

  @override
  String settings_video_openFailed(String error) {
    return 'The camera could not be opened ($error).';
  }

  @override
  String get settings_video_openSystem_mac => 'Open System Settings';

  @override
  String get settings_video_openSystem_win => 'Open Settings';

  @override
  String get settings_video_resolution => 'Resolution';

  @override
  String get settings_video_simulated => 'Simulated preview';

  @override
  String get settings_video_stemWavs => 'WAV of each track';

  @override
  String get settings_video_syncNote =>
      'Adjusted at the end of each take; this is the value the next one starts with.';

  @override
  String get settings_video_syncTitle => 'Sync';

  @override
  String get settings_video_systemDefault => 'System default';

  @override
  String get settings_video_titleOverlay => 'Song title overlay';

  @override
  String get settings_video_volume => 'Volume';

  @override
  String get settings_video_volumeValue => 'normalized to −14 LUFS';

  @override
  String get montageAnchor => '';

  @override
  String get settingsAnchor => '';

  @override
  String get settings_lang_en => 'English';

  @override
  String get settings_lang_es => 'Español';

  @override
  String get settings_lang_label => 'Language';

  @override
  String get settings_lang_title => 'Language';

  @override
  String get settings_lib_cancel => 'Cancel';

  @override
  String get settings_lib_change => 'Change folder';

  @override
  String get settings_lib_clean => 'Clean discarded takes and stems';

  @override
  String get settings_lib_cleanTitle => 'Clean the whole library';

  @override
  String get settings_lib_folder => 'Project folder';

  @override
  String get settings_lib_moveHere => 'Move songs here';

  @override
  String settings_lib_moving(String percent) {
    return 'Moving $percent';
  }

  @override
  String get settings_lib_note =>
      'One folder per song, with its stems, takes and video.';

  @override
  String get settings_lib_pointOnly => 'Just point to this folder';

  @override
  String settings_lib_relocateMessage(String path) {
    return '“$path”: move the existing songs to the new folder or just point to it?';
  }

  @override
  String get settings_lib_title => 'Library';

  @override
  String get settings_lib_usage => 'Space used';

  @override
  String get settings_lib_workInProgress =>
      'There is work in progress. Wait for the separations to finish and change the folder again.';

  @override
  String get settings_models_delete => 'Delete';

  @override
  String get settings_models_deleteMessage =>
      'It will be downloaded again the next time you separate a song.';

  @override
  String get settings_models_deleteTitle => 'Delete the model';

  @override
  String get settings_models_download => 'Download';

  @override
  String settings_models_downloading(String percent) {
    return 'Downloading $percent';
  }

  @override
  String get settings_models_error => 'Error';

  @override
  String settings_models_installed(String size) {
    return 'Downloaded · $size';
  }

  @override
  String get settings_models_installing => 'Installing…';

  @override
  String get settings_models_note =>
      'They are downloaded the first time they are used.';

  @override
  String settings_models_pending(String size) {
    return 'Pending · $size';
  }

  @override
  String get settings_models_title => 'Models';

  @override
  String get settings_models_verifying => 'Verifying…';

  @override
  String get settings_subtitle =>
      'Set it up once and every screen uses it. It is saved in your machine profile.';

  @override
  String get settings_tabAudio => 'Audio';

  @override
  String get settings_tabLibrary => 'Library';

  @override
  String get settings_tabVideo => 'Camera & video';

  @override
  String get settings_tools_checking => 'checking…';

  @override
  String get settings_tools_embedded => 'bundled';

  @override
  String get settings_tools_note =>
      'Import from link uses yt-dlp, Deno and ffmpeg, which are bundled in the app. If YouTube changes and downloads fail, update yt-dlp.';

  @override
  String get settings_tools_revert => 'Revert to bundled version';

  @override
  String get settings_tools_title => 'External sources';

  @override
  String get settings_tools_unavailable => 'unavailable';

  @override
  String get settings_tools_update => 'Update yt-dlp';

  @override
  String get settings_tools_updated => 'up to date';

  @override
  String settings_tools_updateDone(String version) {
    return 'yt-dlp updated to $version.';
  }

  @override
  String settings_tools_upToDate(String version) {
    return 'You already have the latest version ($version).';
  }

  @override
  String get montageAddCut => 'Add cut';

  @override
  String get montageAddCutHelp => 'Creates a cut at the preview position';

  @override
  String montageAudioOnlyParts(String parts) {
    return 'No video (audio only, no frame): $parts.';
  }

  @override
  String montageAutoPart(String part) {
    return 'Automatic ($part)';
  }

  @override
  String get montageBand => 'Video section';

  @override
  String get montageCaption => 'Label with title and artist';

  @override
  String montageClipped(String file) {
    return '$file: clipped';
  }

  @override
  String get montageClose => 'Close';

  @override
  String get montageCodecH264 => 'H.264';

  @override
  String get montageCodecHevc => 'HEVC';

  @override
  String get montageContainer => 'Container';

  @override
  String get montageContainerMov => 'MOV';

  @override
  String get montageContainerMp4 => 'MP4';

  @override
  String get montageCutDelete => 'Delete cut';

  @override
  String montageCutFrom(String t) {
    return 'Take priority from $t';
  }

  @override
  String get montageCutGapsToggle => 'Cut gaps without takes';

  @override
  String montageCutNoTake(String t) {
    return 'No take at $t';
  }

  @override
  String get montageCutPartFallback => 'The part';

  @override
  String montageCutUncovered(String t, String part) {
    return '$t · $part has no take here: the automatic one is shown';
  }

  @override
  String get montageEmptyNoSongs =>
      'No songs with recorded takes yet. Record a part with video in Record.';

  @override
  String montageErrExport(String error) {
    return 'Could not export the video ($error)';
  }

  @override
  String get montageErrNoTakes => 'There are no takes with video to edit.';

  @override
  String get montageExport => 'Export video';

  @override
  String get montageExportCancel => 'Cancel export';

  @override
  String montageExportDone(String path) {
    return 'Video exported: $path';
  }

  @override
  String get montageExportSection => 'Export';

  @override
  String montageExportStage(String stage) {
    return '$stage…';
  }

  @override
  String get montageExportWait => 'Wait for the framing analysis to finish';

  @override
  String get montageFormat => 'Format';

  @override
  String montageFpsLabel(double n) {
    final intl.NumberFormat nNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String nString = nNumberFormat.format(n);

    return '$nString fps';
  }

  @override
  String get montageGoRecord => 'Go to Record';

  @override
  String get montageFrames => 'Frames';

  @override
  String get montageFramingDone => 'Done';

  @override
  String get montageFramingFixedHelp =>
      'Automatic crop: drag it to move; the corner handle scales it.';

  @override
  String get montageFramingFixedHelpManual =>
      'Manual adjustment: drag the box to move it; the corner handle scales it.';

  @override
  String get montageFramingFollow => 'Follow the guitar';

  @override
  String get montageFramingFollowHelp =>
      'The crop follows the guitar\'s path; drag over the frame to pan it.';

  @override
  String get montageFramingInstant => 'Instant';

  @override
  String get montageFramingNoImage => 'No image at this moment';

  @override
  String get montageFramingReanalyze => 'Reanalyze';

  @override
  String get montageFramingReset => 'Reset';

  @override
  String montageFramingOffsetX(String v) {
    return 'X offset, value $v';
  }

  @override
  String montageFramingOffsetY(String v) {
    return 'Y offset, value $v';
  }

  @override
  String montageFramingTitle(String part) {
    return 'Framing · $part';
  }

  @override
  String montageFramingZoom(String z) {
    return 'Zoom, value ×$z';
  }

  @override
  String get montageKeepAspect => 'Keep video aspect ratio';

  @override
  String get montageKeepAspectHelp => 'Only in stacked and single-shot layouts';

  @override
  String get montageLayout => 'Layout';

  @override
  String montageLegend(String anticipation) {
    return 'Filled bar = on screen; dashed outline = recorded; striped = cut gaps. The lead appears only in the solo, and its entry starts $anticipation before the first note. Click to move the preview.';
  }

  @override
  String get montageLegendCuts =>
      ' In the Plane lane, click to add a cut (snaps to the beat), click a mark to choose the guitar, and drag to move it.';

  @override
  String get montageLimiter => 'Limiter';

  @override
  String montageLimiterApplied(double db) {
    final intl.NumberFormat dbNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dbString = dbNumberFormat.format(db);

    return ' · limiter −$dbString dB';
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

    return 'Final loudness: $lufsString LUFS · true peak $tpString dBTP$suffix';
  }

  @override
  String get montageLimiterBoth =>
      'The limiter could not reach −14 LUFS and −1 dBTP at the same time: the mix stays at the values shown.';

  @override
  String get montageLimiterIdle => ' · limiter not active';

  @override
  String get montageLimiterPeak =>
      'Gain was limited to avoid exceeding −1 dBTP: the mix stays below −14 LUFS.';

  @override
  String get montageNoTake => 'No take';

  @override
  String get montageNoVideoBody =>
      'The edit uses the best take of each part. Record some parts with the camera and come back.';

  @override
  String get montageNoVideoTitle => 'No takes with video yet';

  @override
  String get montageNormalize => 'Normalize volume to -14 LUFS';

  @override
  String get montageNotNormalized => '(not normalized)';

  @override
  String get montagePartNames => 'Name of each part';

  @override
  String get montagePickSong => 'Pick a song';

  @override
  String get montagePlane => 'Plane';

  @override
  String montagePreviewTitle(String canvas) {
    return 'Preview · $canvas';
  }

  @override
  String get montageResolution => 'Resolution';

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
  String get montageRevealExplorer => 'Show in File Explorer';

  @override
  String get montageRevealFinder => 'Show in Finder';

  @override
  String get montageSingleRhythm => 'Single-shot rhythm';

  @override
  String montageTakesCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n takes',
      one: '1 take',
    );
    return '$_temp0';
  }

  @override
  String get montageTitle => 'Edit';

  @override
  String get montageTrackWAVs => 'WAV of each track';

  @override
  String montageTracksDir(String path) {
    return 'WAV per track in $path';
  }

  @override
  String get montageTransitions => 'Transitions';

  @override
  String get montageCutAuto => 'Automatic';

  @override
  String get montageCutsClear => 'Clear cuts';

  @override
  String get montageFramingOffsetXLabel => 'Offset X';

  @override
  String get montageFramingOffsetYLabel => 'Offset Y';

  @override
  String montageFramingStatusAnalyzing(int percent) {
    return 'Analyzing the guitar… $percent%';
  }

  @override
  String montageFramingStatusDetected(int detected, int samples) {
    return 'Guitar detected in $detected of $samples samples.';
  }

  @override
  String montageFramingStatusFailed(String message) {
    return 'Could not analyze the take ($message).';
  }

  @override
  String get montageFramingStatusNoDetection =>
      'No detection: the whole frame is used, centered. You can place the box by hand.';

  @override
  String get montageFramingStatusQueued => 'Queued to analyze the guitar…';

  @override
  String get montageFramingZoomLabel => 'Zoom';

  @override
  String get montageLaneAudioOnly => 'Audio only';

  @override
  String get montageLaneDragHelp => 'Drag to reorder the boxes';

  @override
  String get montageLaneFraming => 'Framing';

  @override
  String get montageLaneNoSolos => 'No solos marked';

  @override
  String get montageLayoutGridDesc => 'Landscape · 3 or 4 takes';

  @override
  String get montageLayoutGridName => 'Grid';

  @override
  String get montageLayoutSideDesc => 'Landscape · 1920 × 1080';

  @override
  String get montageLayoutSideName => 'Side by side';

  @override
  String get montageLayoutSingleLandscapeDesc => 'Landscape · rhythm and solo';

  @override
  String get montageLayoutSinglePortraitDesc => 'Portrait · rhythm and solo';

  @override
  String get montageLayoutSingleName => 'Single shot';

  @override
  String get montageLayoutStackDesc => 'Portrait · 1080 × 1920';

  @override
  String get montageLayoutStackName => 'Stacked';

  @override
  String get montageRetry => 'Retry';

  @override
  String get montageTransitionAnticipation => 'Solo lead-in';

  @override
  String get montageTransitionAudioFade => 'Audio fade';

  @override
  String get montageTransitionAudioFadeValue => '80 ms';

  @override
  String get montageTransitionCorners => 'Corners';

  @override
  String get montageTransitionCornersValue => 'Rounded + shadow';

  @override
  String get montageTransitionEdgeFade => 'Fade in and out';

  @override
  String get montageTransitionEdgeFadeValue => '1 bar';

  @override
  String get montageTransitionEntry => 'Entrance';

  @override
  String get montageTransitionEntryValue => 'Scale 92→100% + sharpness';

  @override
  String get montageTransitionRelocate => 'Relocation';

  @override
  String get montageTransitionRelocateValue => 'Spring · 0.5 s';

  @override
  String get errorAnchor => '';

  @override
  String get error_unknown => 'Unknown error';

  @override
  String get error_importNoticeM4aFallback =>
      'No Opus: downloaded as M4A, highs up to ~16 kHz';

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
    return 'Could not separate $title: $detail';
  }

  @override
  String error_importUnsupportedFormat(String name) {
    return 'Unsupported format (wav, flac or mp3): $name';
  }

  @override
  String error_importFileNotFound(String path) {
    return 'File not found: $path';
  }

  @override
  String error_takeNotFound(String takeId) {
    return 'There is no take with id $takeId.';
  }

  @override
  String get error_takeAudioMissing =>
      'The take does not exist or has no processed audio.';

  @override
  String error_deleteFailed(String detail) {
    return 'Could not delete from disk: $detail';
  }

  @override
  String error_trashFailed(String detail) {
    return 'Could not move to the Trash: $detail';
  }

  @override
  String error_internal(String detail) {
    return '$detail';
  }

  @override
  String get error_relocateInProgress => 'The folder is already being changed.';

  @override
  String get error_projectFolderMissing => 'The song folder does not exist.';

  @override
  String error_libraryRevealFailed(String detail) {
    return 'Could not open the folder: $detail';
  }

  @override
  String error_revealFileFailed(String detail) {
    return 'Could not show the file: $detail';
  }

  @override
  String get error_noProjectsFolder => 'No projects folder is set.';

  @override
  String error_projectsFolderMissing(String path) {
    return 'The projects folder does not exist: $path';
  }

  @override
  String error_projectsFolderSaveFailed(String detail) {
    return 'Could not save the projects folder: $detail';
  }

  @override
  String error_playlistItemNotFound(String id) {
    return 'That song is not in the list ($id).';
  }

  @override
  String get error_playlistCandidateNotFound =>
      'That candidate does not belong to this song.';

  @override
  String get error_separationAudioMissing => 'The song\'s audio is missing.';

  @override
  String get audioErrorNotConnected =>
      'Could not play: the audio output is not connected. Check it in Settings.';

  @override
  String get audioErrorSampleRate =>
      'Could not play: the audio output runs at a different sample rate.';

  @override
  String get audioErrorBusy =>
      'Could not play: another application is using the audio output.';

  @override
  String get audioErrorUnavailable =>
      'Could not play: the audio output does not open.';

  @override
  String error_profileSaveFailed(String detail) {
    return 'Could not save the profile: $detail';
  }

  @override
  String error_calibrationSaveFailed(String detail) {
    return 'Could not save the calibration: $detail';
  }

  @override
  String get error_calibrationNoSettings => 'There are no audio settings.';

  @override
  String error_hostRateMismatch(String rate) {
    return 'This song is not at the working sample rate ($rate): it cannot be recorded.';
  }

  @override
  String get error_hostNoStems =>
      'This song has no stems to play in the background: it cannot be recorded.';

  @override
  String error_hostDeviceFailed(String detail) {
    return 'Could not use the device for the backing ($detail).';
  }

  @override
  String error_takeSaveFailed(String detail) {
    return 'Could not save the take: $detail';
  }

  @override
  String error_recordStartFailed(String detail) {
    return 'Could not start recording: $detail';
  }

  @override
  String error_takeInterrupted(String detail) {
    return '$detail mid-take: what was recorded has been saved.';
  }

  @override
  String get error_audioReasonDeviceDisconnected =>
      'The device was disconnected.';

  @override
  String error_audioReasonSampleRateChanged(String rate) {
    return 'The device switched to $rate.';
  }

  @override
  String get error_audioReasonDeviceNotOpen => 'The device is not open.';

  @override
  String get error_audioReasonBackingNotPlaying =>
      'The backing is not playing through the device.';

  @override
  String get error_takeRigDelayUnreliable =>
      'The rig delay could not be measured reliably on this take (too much delay or reverb): the last good value was used.';

  @override
  String get error_takeNoSink => 'There is nowhere to save the take.';

  @override
  String error_recordFailed(String detail) {
    return 'Could not record the take ($detail).';
  }

  @override
  String get error_projectOrphanTakes =>
      'This project has takes on disk without an index; it has not been modified. Restore `project.json` from the `.bak` copy.';

  @override
  String error_takeDeleteFailed(String detail) {
    return 'Could not delete the take ($detail).';
  }

  @override
  String error_loadStemsFailed(String detail) {
    return 'Could not load the stems ($detail).';
  }

  @override
  String error_loadAudioOutputFailed(String detail) {
    return 'Could not open the audio output ($detail).';
  }

  @override
  String error_loadTakesFailed(String detail) {
    return 'Could not load your previous takes ($detail).';
  }

  @override
  String error_takeProjectSaveFailed(String detail) {
    return 'Could not save the take in the project ($detail).';
  }

  @override
  String get error_takeProjectSaveUnsupported =>
      'Could not save the take in the project (this store does not keep takes).';

  @override
  String get error_recordCameraNone =>
      'No camera is connected. Only audio will be recorded.';

  @override
  String get error_recordCameraChosenMissing =>
      'The camera chosen in Settings is not connected. Only audio will be recorded.';

  @override
  String get error_recordCameraDisconnected =>
      'The camera was disconnected. Only audio will be recorded.';

  @override
  String error_recordCameraOpenFailed(String detail) {
    return 'Could not open the camera ($detail). Only audio will be recorded.';
  }

  @override
  String get error_previewCameraNone => 'No camera is connected.';

  @override
  String get error_previewCameraChosenMissing =>
      'The chosen camera is disconnected.';

  @override
  String get error_previewCameraDenied =>
      'ToneForge does not have permission to use the camera.';

  @override
  String error_previewCameraOpenFailed(String detail) {
    return 'Could not open the camera ($detail).';
  }

  @override
  String error_cameraPrivacyOpenFailed(String detail) {
    return 'Could not open the system settings: $detail';
  }

  @override
  String error_projectReadFailed(String detail) {
    return 'Could not read project.json: $detail';
  }

  @override
  String get error_takeNoAudio => 'This take has no audio to play.';

  @override
  String error_takeLoadFailed(String detail) {
    return 'Could not prepare the take ($detail).';
  }

  @override
  String error_videoFailed(String detail) {
    return 'Could not convert this take\'s video to H.264: $detail.';
  }

  @override
  String error_videoUnreadable(String detail) {
    return 'Could not read the video ($detail)';
  }

  @override
  String error_videoFfmpegFailed(String detail) {
    return 'ffmpeg could not convert it ($detail)';
  }

  @override
  String error_videoVerificationFailed(String detail) {
    return 'The conversion failed verification: $detail; the original is kept';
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

    return 'Latency: $msString ms · $samplesString samples';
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

    return 'Spread: $msString ms · $samplesString samples';
  }

  @override
  String error_calRowRigDelay(num ms) {
    final intl.NumberFormat msNumberFormat =
        intl.NumberFormat.decimalPatternDigits(
          locale: localeName,
          decimalDigits: 2,
        );
    final String msString = msNumberFormat.format(ms);

    return 'Rig delay: $msString ms · corrected on every take';
  }

  @override
  String get error_calRowRigDelayNone =>
      'Rig delay: no reference channel: the calibrated latency is used as is';

  @override
  String error_calRowCorrectedTakes(int count) {
    return 'Corrected takes: $count from this song, made uncalibrated';
  }

  @override
  String error_montagePreviewFailed(String detail) {
    return 'Could not prepare the preview ($detail).';
  }

  @override
  String error_montagePreviewVideoFailed(String detail) {
    return 'Could not prepare the preview: $detail';
  }

  @override
  String error_montagePreviewComposeFailed(String detail) {
    return 'Could not compose the preview ($detail).';
  }

  @override
  String error_montageAudioMixFailed(String detail) {
    return 'Could not mix the preview audio ($detail).';
  }

  @override
  String error_montageAudioOpenFailed(String detail) {
    return 'Could not open the preview audio ($detail).';
  }

  @override
  String error_audioPlayFailed(String detail) {
    return 'Could not play: the audio output does not open ($detail).';
  }

  @override
  String error_audioOpenFailed(String detail) {
    return 'Could not open the audio output ($detail).';
  }

  @override
  String error_montageExportFailed(String detail) {
    return 'Could not export the video ($detail).';
  }

  @override
  String get error_montageStageMixing => 'Mixing the audio';

  @override
  String get error_montageStageEncoding => 'Encoding the video';

  @override
  String get error_montageNoVideoTakes =>
      'There are no takes with video to edit.';

  @override
  String get error_montageExportRunning => 'An export is already in progress.';

  @override
  String get error_montageVideosConverting =>
      'Some take videos are being converted to H.264 (or their conversion failed): wait for them to finish.';

  @override
  String get error_montageFramingPending =>
      'The framing analysis has not finished yet.';

  @override
  String get error_montageTakeNoVideo => 'The take has no video.';

  @override
  String error_montageFrameReadFailed(String detail) {
    return 'Could not read the take’s frame ($detail).';
  }

  @override
  String get error_montageTakeNoFrame =>
      'The take has no picture at that moment.';

  @override
  String error_montageFrameSaveFailed(String detail) {
    return 'Could not save the frame ($detail).';
  }

  @override
  String get error_backingNoStems => 'This song has no stems to play.';

  @override
  String error_studySectionsSaveFailed(String detail) {
    return 'Could not save the sections: $detail';
  }

  @override
  String error_studySaveFailed(String detail) {
    return 'Could not save the study: $detail';
  }

  @override
  String error_studyNamesSaveFailed(String detail) {
    return 'Could not save the names: $detail';
  }

  @override
  String error_studyGuitarOptionsSaveFailed(String detail) {
    return 'Could not save the options: $detail';
  }

  @override
  String get error_guitarLeadModelUnavailable =>
      'Lead guitar model unavailable';

  @override
  String error_guitarLeadModelUnavailableDetail(String detail) {
    return 'Lead guitar model unavailable: $detail';
  }

  @override
  String error_modelUnavailableHttp(String modelName, String status) {
    return 'Could not download the model \"$modelName\" (HTTP $status).';
  }

  @override
  String error_modelUnavailableOffline(String modelName) {
    return 'The model \"$modelName\" is missing and there is no connection.';
  }

  @override
  String error_modelUnavailable(String modelName, String detail) {
    return 'Could not prepare the model \"$modelName\": $detail';
  }

  @override
  String error_modelMissingLocal(String modelName, String path) {
    return 'The model \"$modelName\" is missing; copy it to $path';
  }

  @override
  String get error_separationHelperMissing =>
      'The separation helper (tf-separate) was not found next to the app.';

  @override
  String error_separationMemoryLimit(String gb) {
    return 'Separation exceeded the memory limit ($gb GB).';
  }

  @override
  String error_separationHelperFailed(String code) {
    return 'The separation helper failed (code $code).';
  }

  @override
  String error_separationHelperFailedTail(String code, String tail) {
    return 'The separation helper failed (code $code). $tail';
  }

  @override
  String error_separationInvalidInput(String detail) {
    return 'Invalid input: $detail';
  }

  @override
  String get error_separationNotFinished =>
      'This song has no finished separation.';

  @override
  String get error_tabMissingTrack => 'Missing \"track\".';

  @override
  String error_tabUnknownTrack(String track) {
    return 'Unknown track: $track.';
  }

  @override
  String get error_tabBadSource =>
      '\"source\" must be \"automatic\" or \"songsterr\".';

  @override
  String get error_tabNoLibrary => 'There is no library to save the source in.';

  @override
  String error_tabSourceSaveFailed(String detail) {
    return 'Could not save the source: $detail';
  }

  @override
  String get error_tabNoScore => 'There is no score yet.';

  @override
  String get error_tabNotReadyTranscribe =>
      'The tab is not ready to transcribe.';

  @override
  String error_tabTrackNotTranscribable(String track) {
    return 'Track \"$track\" cannot be transcribed.';
  }

  @override
  String error_tabUnknownSpanAction(String action) {
    return 'Unknown span action: $action.';
  }

  @override
  String get error_tabPositionNotInScore =>
      'That position is not in the score.';

  @override
  String get error_tabNotReady => 'The tab is not ready.';

  @override
  String get error_tabValueNotDigit => '\"value\" must be a digit.';

  @override
  String error_tabUnknownDrumPiece(String piece) {
    return 'Unknown drum piece: $piece.';
  }

  @override
  String error_tabUnknownOrnament(String name) {
    return 'Unknown ornament: $name.';
  }

  @override
  String get error_tabMissingTrackPreset =>
      'Valid \"track\" and \"preset\" are required.';

  @override
  String error_tabUnknownEditOp(String op) {
    return 'Unknown edit operation: $op.';
  }

  @override
  String get error_tabNoScoreToExport => 'There is no score to export yet.';

  @override
  String get error_tabBadBase64 => '\"data\" is not valid base64.';

  @override
  String error_tabExportSaveFailed(String file, String detail) {
    return 'Could not save $file: $detail';
  }

  @override
  String error_tabNoticeRedone(String redone) {
    return 'Redone: $redone. Their audio changed, so the edits to those tracks were lost.';
  }

  @override
  String error_tabNoticeTranscriptionBoth(String shifted, String dropped) {
    return 'Transcription: $shifted notes outside the tuning\'s range were moved up or down an octave and $dropped were removed because they did not fit the strings.';
  }

  @override
  String error_tabNoticeTranscriptionShifted(String shifted) {
    return 'Transcription: $shifted notes outside the tuning\'s range were moved up or down an octave.';
  }

  @override
  String error_tabNoticeTranscriptionDropped(String dropped) {
    return 'Transcription: $dropped were removed because they did not fit the strings.';
  }

  @override
  String error_tabDetail(String detail) {
    return '$detail';
  }

  @override
  String error_tabSoundfontMissing(String path) {
    return 'The synthesis soundfont is missing ($path).';
  }

  @override
  String get error_tabFlashNoHits => 'No hits selected.';

  @override
  String get error_tabFlashNoNotes => 'No notes selected.';

  @override
  String error_tabFlashTuningReport(String shifted, String dropped) {
    return '$shifted notes were moved an octave and $dropped were removed because they did not fit the tuning.';
  }

  @override
  String error_tabFlashSaveFailed(String detail) {
    return 'Could not save the tab: $detail';
  }

  @override
  String error_tabFlashSynthFailed(String detail) {
    return 'Could not synthesize the track: $detail';
  }

  @override
  String error_tabFlashExported(String file) {
    return 'Saved $file.';
  }

  @override
  String get error_tabEditNothingSelected => 'Nothing is selected.';

  @override
  String get error_tabEditWrongTrackKind =>
      'That edit does not apply to this track.';

  @override
  String get error_tabEditNoString =>
      'There is no other string in that direction.';

  @override
  String get error_tabEditFretRange => 'The fret would leave 0–24.';

  @override
  String get error_tabEditStringOccupied =>
      'There is already a note on that string at that point.';

  @override
  String get error_tabEditInvalidPosition =>
      'That position is not on the track\'s grid.';

  @override
  String get error_tabEditInvalidDuration => 'That duration does not fit.';

  @override
  String get error_tabEditNoTieOrigin =>
      'There is no earlier identical note on that string to tie to.';

  @override
  String get error_songsterrAligning => 'Aligning with the audio…';

  @override
  String get error_songsterrLoadUnsupported =>
      'This program cannot read Songsterr pages.';

  @override
  String get error_songsterrLoadOffline => 'The page could not be loaded.';

  @override
  String get error_songsterrLoadTimeout => 'The page took too long to load.';

  @override
  String get error_songsterrLoadCancelled => 'Load cancelled.';

  @override
  String error_songsterrLoadHttp(int status) {
    return 'The page responded with error $status.';
  }

  @override
  String get error_songsterrNothingToAlign =>
      'No Songsterr guitar or bass track could be measured against the song\'s audio.';

  @override
  String get error_songsterrNoBeatGrid => 'The song has no beat analysis yet.';

  @override
  String error_songsterrPercent(int n) {
    return '$n %';
  }

  @override
  String error_songsterrGridSaveFailed(String detail) {
    return 'Could not save the Songsterr grid: $detail';
  }
}
