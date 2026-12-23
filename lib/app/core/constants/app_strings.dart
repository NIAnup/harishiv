/// Calm, respectful, non-gamified UI copy for Naam Jap.
///
/// Metrics always use actual counts, malas, and days — never percentages.
class AppStrings {
  AppStrings._();

  static const String appName = 'Naam Jap';

  // Bottom navigation
  static const String navJap = 'Jap';
  static const String navMantras = 'Mantras';
  static const String navProgress = 'Progress';
  static const String navSettings = 'Settings';

  // Jap screen
  static const String morningPractice = 'Morning practice';
  static const String of108Beads = 'of 108 beads';
  static const String tapToChant = 'Tap to chant';
  static const String statMalas = 'Malas';
  static const String statTodayGoal = 'Today / Goal';
  static const String statStreak = 'Streak';
  static const String tapEyesClosed = 'Tap here with eyes closed';
  static const String malaCompleteTitle = '108 beads complete';
  static const String malaCompleteSubtitle = '1 mala offered in stillness';
  static const String resetDialogTitle = 'Reset current mala?';
  static const String resetDialogBody =
      'This clears the current bead count back to 0. Completed malas today remain saved.';
  static const String keepCount = 'Keep count';
  static const String resetToZero = 'Reset to 0';

  // Accessibility labels (Jap)
  static const String a11yTapBead = 'Tap to count mantra bead';
  static const String a11yLowerTapPad = 'Eyes-closed chanting tap area';
  static const String a11yUndo = 'Undo last bead';
  static const String a11yReset = 'Reset current mala';
  static const String a11ySound = 'Toggle bell sound';
  static const String a11yVibrate = 'Toggle gentle vibration';
  static const String a11yDismissCelebration = 'Dismiss celebration';

  // Mantras screen
  static const String mantrasTitle = 'Mantras';
  static const String mantrasSubtitle = 'Choose a sacred chant for your daily jap';
  static const String builtInMantrasSection = 'Sacred mantras';
  static const String myMantrasSection = 'My mantras';
  static const String emptyCustomMantras =
      'Add a personal mantra or sankalpa to chant offline anytime.';
  static const String addFirstMantra = 'Add custom mantra';
  static const String customButton = 'Custom';
  static const String useForJap = 'Use for Jap';
  static const String selectedForJap = 'Selected for Jap';
  static const String addCustomTitle = 'Add custom mantra';
  static const String editCustomTitle = 'Edit custom mantra';
  static const String inputTitleLabel = 'Title (Hindi)';
  static const String inputTitleHint = 'वासुदेव मंत्र';
  static const String inputTitleHindiNote = 'Always saved in Hindi (Devanagari): ';
  static const String inputTitleRequired = 'Please enter a title';
  static const String inputMantraTextLabel = 'Mantra text (Hindi)';
  static const String inputDevanagariLabel = 'Devanagari or title';
  static const String inputDevanagariHint = 'ॐ नमो भगवते वासुदेवाय';
  static const String inputMantraRequired = 'Please enter the mantra text';
  static const String inputTranslitLabel = 'Transliteration (optional)';
  static const String inputTranslitHint = 'Om Namo Bhagavate Vasudevaya';
  static const String inputMeaningLabel = 'Meaning or note (optional)';
  static const String inputMeaningHint = 'Personal morning sankalpa';
  static const String inputAudioLabel = 'Audio file (optional)';
  static const String inputAudioHint =
      'Saved offline on this device. Plays instead of Read aloud.';
  static const String chooseAudioFile = 'Choose audio file';
  static const String changeAudio = 'Change';
  static const String removeAudio = 'Remove';
  static const String audioPickError =
      'Could not load the selected audio file. Please try another file.';
  static const String audioSavedBadge = 'Audio saved';
  static const String defaultCustomMeaning = 'Personal mantra for daily chanting.';
  static const String cancel = 'Cancel';
  static const String saveMantra = 'Save mantra';
  static const String saveChanges = 'Save changes';
  static const String deleteMantraTitle = 'Delete this mantra?';
  static const String deleteMantraBody =
      'This removes the mantra from My mantras. Past chanting logs remain safely saved.';
  static const String deleteAction = 'Delete';
  static const String a11yEditMantra = 'Edit custom mantra';
  static const String a11yDeleteMantra = 'Delete custom mantra';

  // Mantra Player screen
  static const String nowChanting = 'Now chanting';
  static const String speedLabel = 'Speed';
  static const String repeatLabel = 'Repeat';
  static const String a11yBackToMantras = 'Back to mantras';
  static const String a11yPreviousMantra = 'Previous mantra';
  static const String a11yNextMantra = 'Next mantra';
  static const String a11yPlayMantra = 'Play mantra';
  static const String a11yPauseMantra = 'Pause mantra';
  static const String a11yResumeMantra = 'Resume mantra';
  static const String a11yStopMantra = 'Stop mantra';
  static const String voiceHindiLabel = 'Hindi voice';
  static const String voiceEnglishLabel = 'English voice';
  static const String speakingAloudLabel = 'Reading aloud';
  static const String readAloudButton = 'Read aloud';
  static const String retryButton = 'Try again';
  static const String playbackCompleteLabel = 'Repetition complete';
  static const String pausedForInterruption =
      'Paused for an audio interruption. Tap play to resume.';
  static const String pausedHeadphonesUnplugged =
      'Paused because headphones were unplugged.';
  static const String pausedInBackground =
      'Paused while the app was in the background.';
  static const String errorMissingAudioTitle = 'Audio file not added yet';
  static const String errorMissingHindiVoiceTitle =
      'Hindi voice not installed';
  static const String errorMissingHindiVoiceMessage =
      'Install a Hindi (hi-IN) voice to read Devanagari mantras aloud. On Android: Settings → Accessibility → Text-to-speech → Install voice data → Hindi. On iOS: Settings → Accessibility → Spoken Content → Voices → Hindi.';
  static const String errorMissingEnglishVoiceTitle =
      'Device voice unavailable';
  static const String errorMissingEnglishVoiceMessage =
      'Check your device Text-to-speech settings and install an English voice, then try again.';
  static const String errorPlaybackTitle = 'Unable to play audio';
  static const String errorPlaybackMessage =
      'The audio file could not be played. You can listen with your device voice instead.';
  static const String errorSpeechFailedTitle = 'Speech paused';
  static const String errorSpeechFailedMessage =
      'Your device speech engine could not read this mantra right now. Please try again.';

  // Progress screen
  static const String progressTitle = 'Progress';
  static const String progressSubtitle = 'Steady daily chanting counts & malas';
  static const String tabWeek = 'Week';
  static const String tabMonth = 'Month';
  static const String tabYear = 'Year';
  static const String thisWeek = 'This week';
  static const String december = 'December';
  static const String yearPractice = '2026 practice';
  static const String activeDaysLabel = '112 active days';
  static const String zeroChants = '0 chants';
  static const String maxBucketChants = '540+ chants';
  static const String metricTotalChants = 'Total chants';
  static const String metricTotalSubtitle = 'All mantras';
  static const String metricMalas = 'Malas';
  static const String metricMalasSubtitle = '108 beads each';
  static const String metricBestDay = 'Best day';
  static const String metricLongestStreak = 'Longest streak';
  static const String dailyLogTitle = 'Daily chanting log';
  static const String dailyLogSubtitle = 'View sessions by date or add offline chants';

  // Daily chanting log screen
  static const String addOfflineChants = 'Add offline';
  static const String addOfflineTitle = 'Add offline chants';
  static const String offlineMalaHint = 'Completed malas (108 beads each)';
  static const String saveChants = 'Save chants';
  static const String noSessionsYet = 'No chanting sessions recorded yet.';
  static const String a11yBackToProgress = 'Back to progress';

  // Settings screen
  static const String settingsTitle = 'Settings';
  static const String settingsSubtitle = 'Daily practice & private backup';
  static const String backupTitle = 'Google Drive backup';
  static const String backupPrivacyNote =
      'Your chanting data stays on your phone unless you turn on backup.';
  static const String lastBackup = 'Last backup';
  static const String backupSize = 'Backup size';
  static const String googleAccount = 'Google account';
  static const String backUpNow = 'Back up now';
  static const String restore = 'Restore';
  static const String autoBackupLabel = 'Auto-backup to Google Drive';
  static const String backupJustNow = 'Just now';
  static const String restoreMessage = 'Latest backup restored peacefully.';

  static const String practiceSection = 'Practice';
  static const String dailyGoal = 'Daily goal';
  static const String morningReminder = 'Morning reminder';
  static const String reminderOnLabel = 'Daily at 6:00 AM';
  static const String reminderOffLabel = 'Reminders off';
  static const String a11yGoalMinus = 'Decrease daily goal by 1 mala';
  static const String a11yGoalPlus = 'Increase daily goal by 1 mala';
  static const String a11yReminderToggle = 'Toggle morning reminder';

  static const String appearanceSection = 'Appearance & Language';
  static const String themeLabel = 'Theme';
  static const String themeLight = 'Light';
  static const String themeDark = 'Dark';
  static const String themeSystem = 'System';
  static const String languageLabel = 'Language';
  static const String langEnglish = 'English';
  static const String langHindi = 'हिन्दी';
  static const String langSanskrit = 'संस्कृतम्';
}
