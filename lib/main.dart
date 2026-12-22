import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'app/core/constants/app_strings.dart';
import 'app/core/routes/app_routes.dart';
import 'app/core/theme/app_theme.dart';
import 'app/repositories/backup_repository.dart';
import 'app/repositories/jap_repository.dart';
import 'app/repositories/mantra_repository.dart';
import 'app/repositories/settings_repository.dart';
import 'app/viewmodels/jap/jap_bloc.dart';
import 'app/viewmodels/mantras/mantras_bloc.dart';
import 'app/viewmodels/progress/progress_bloc.dart';
import 'app/viewmodels/settings/settings_bloc.dart';
import 'app/viewmodels/settings/settings_state.dart';

void main() {
  runApp(const NaamJapApp());
}

class NaamJapApp extends StatelessWidget {
  const NaamJapApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider<MantraRepository>(
          create: (_) => SampleMantraRepository(),
        ),
        RepositoryProvider<JapRepository>(
          create: (_) => SampleJapRepository(),
        ),
        RepositoryProvider<SettingsRepository>(
          create: (_) => SampleSettingsRepository(),
        ),
        RepositoryProvider<BackupRepository>(
          create: (_) => SampleBackupRepository(),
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
            ),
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
    );
  }
}
