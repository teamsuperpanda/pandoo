import 'dart:async';

import 'package:flutter/services.dart';

/// Text shared into Pandoo through the Android share sheet or the text
/// selection menu, and the payload a cold start already carries.
///
/// The Android activity reads `ACTION_SEND` and `ACTION_PROCESS_TEXT` extras and
/// answers on [channel]; the text never leaves the device.
class QuickAddIntentService {
  factory QuickAddIntentService() => _instance;
  QuickAddIntentService._();
  static final QuickAddIntentService _instance = QuickAddIntentService._();

  static const MethodChannel channel = MethodChannel('pandoo/quick_add_intent');

  final _shared = StreamController<String>.broadcast();
  bool _started = false;

  /// Shared text that arrived while the app was running or that launched it.
  Stream<String> get sharedTexts => _shared.stream;

  /// Starts listening for a warm share and replays the one that launched a cold
  /// start. The platform answers with null once that line has been read.
  Future<void> start() async {
    if (!_started) {
      _started = true;
      channel.setMethodCallHandler((call) async {
        if (call.method == 'sharedText') _add(call.arguments);
        return null;
      });
    }
    try {
      _add(await channel.invokeMethod<String>('initialText'));
    } on PlatformException catch (_) {
      // No handler on this platform; there is nothing to replay.
    } on MissingPluginException catch (_) {}
  }

  void _add(Object? text) {
    if (text is! String) return;
    final trimmed = text.trim();
    if (trimmed.isEmpty) return;
    _shared.add(trimmed);
  }

  Future<void> stop() async {
    channel.setMethodCallHandler(null);
    _started = false;
  }
}
