import 'dart:async';

import 'package:flutter/services.dart';
import 'package:pandoo/services/settings_service.dart';

/// Fires the shared light feedback unless the user turned haptics off.
void lightHaptic({bool? enabled}) {
  if (!(enabled ?? SettingsService().getHapticsEnabled())) return;
  unawaited(HapticFeedback.lightImpact());
}
