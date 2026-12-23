import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'app/core/constants/app_strings.dart';
import 'app/core/routes/app_routes.dart';
import 'app/core/theme/app_theme.dart';
import 'app/repositories/backup_repository.dart';
import 'app/repositories/jap_repository.dart';
import 'app/repositories/mantra_playback_repository.dart';
import 'app/repositories/mantra_repository.dart';
import 'app/repositories/settings_repository.dart';
import 'app/services/audio_service.dart';
import 'app/services/storage_service.dart';
import 'app/viewmodels/jap/jap_bloc.dart';
import 'app/viewmodels/jap/jap_event.dart';
import 'app/viewmodels/mantras/mantras_bloc.dart';
import 'app/viewmodels/mantras/mantras_event.dart';
import 'app/viewmodels/mantras/mantras_state.dart';
import 'app/viewmodels/progress/progress_bloc.dart';
import 'app/viewmodels/settings/settings_bloc.dart';
import 'app/viewmodels/settings/settings_state.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final storageService = SharedPrefsStorageService();
  final mantraRepository = LocalMantraRepository(storageService: storageService);
  await mantraRepository.load();

  final audioService = DeviceAudioService();
  final playbackRepository =
      DefaultMantraPlaybackRepository(audioService: audioService);

  runApp(
    NaamJapApp(
      mantraRepository: mantraRepository,
      playbackRepository: playbackRepository,
    ),
  );
}

class NaamJapApp extends StatelessWidget {
  const NaamJapApp({
    super.key,
    this.mantraRepository,
    this.playbackRepository,
    this.japRepository,
    this.settingsRepository,
    this.backupRepository,
  });

  final MantraRepository? mantraRepository;
  final MantraPlaybackRepository? playbackRepository;
  final JapRepository? japRepository;
  final SettingsRepository? settingsRepository;
  final BackupRepository? backupRepository;

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider<MantraRepository>(
          create: (_) => mantraRepository ?? SampleMantraRepository(),
        ),
        RepositoryProvider<MantraPlaybackRepository>(
          create: (_) =>
              playbackRepository ??
              DefaultMantraPlaybackRepository(
                audioService: DeviceAudioService(),
              ),
        ),
        RepositoryProvider<JapRepository>(
          create: (_) => japRepository ?? SampleJapRepository(),
        ),
        RepositoryProvider<SettingsRepository>(
          create: (_) => settingsRepository ?? SampleSettingsRepository(),
        ),
        RepositoryProvider<BackupRepository>(
          create: (_) => backupRepository ?? SampleBackupRepository(),
        ),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider<JapBloc>(
            create: (context) => JapBloc(
              japRepository: context.read<JapRepository>(),
              mantraRepository: context.read<MantraRepository>(),
            ),
          ),
          BlocProvider<MantrasBloc>(
            create: (context) => MantrasBloc(
              mantraRepository: context.read<MantraRepository>(),
            )..add(const MantrasLoaded()),
          ),
          BlocProvider<ProgressBloc>(
            create: (context) => ProgressBloc(
              japRepository: context.read<JapRepository>(),
            ),
          ),
          BlocProvider<SettingsBloc>(
            create: (context) => SettingsBloc(
              settingsRepository: context.read<SettingsRepository>(),
              backupRepository: context.read<BackupRepository>(),
            ),
          ),
        ],
        child: BlocListener<MantrasBloc, MantrasState>(
          listenWhen: (prev, curr) =>
              prev.selectedMantraId != curr.selectedMantraId ||
              prev.selectedMantra != curr.selectedMantra,
          listener: (context, state) {
            context
                .read<JapBloc>()
                .add(JapMantraChanged(state.selectedMantra));
          },
          child: BlocBuilder<SettingsBloc, SettingsState>(
            buildWhen: (prev, curr) =>
                prev.settings.themeMode != curr.settings.themeMode,
            builder: (context, state) {
              return MaterialApp(
                title: AppStrings.appName,
                debugShowCheckedModeBanner: false,
                theme: AppTheme.light(),
                darkTheme: AppTheme.dark(),
                themeMode: state.settings.themeMode,
                initialRoute: AppRoutes.home,
                onGenerateRoute: AppRoutes.onGenerateRoute,
              );
            },
          ),
        ),
      ),
    );
  }
}
