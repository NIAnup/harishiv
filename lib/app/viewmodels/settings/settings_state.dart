import 'package:equatable/equatable.dart';

import '../../models/user_settings.dart';

class SettingsState extends Equatable {
  const SettingsState({
    required this.settings,
    this.statusNotice,
  });

  final UserSettings settings;
  final String? statusNotice;

  SettingsState copyWith({
    UserSettings? settings,
    String? statusNotice,
    bool clearNotice = false,
  }) {
    return SettingsState(
      settings: settings ?? this.settings,
      statusNotice: clearNotice ? null : (statusNotice ?? this.statusNotice),
    );
  }

  @override
  List<Object?> get props => [settings, statusNotice];
}
