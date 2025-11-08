import 'package:flutter/services.dart';

class ShakeDetector {
  static const EventChannel _eventChannel = EventChannel('shake_event_channel');

  Stream<void> get shakeStream =>
      _eventChannel.receiveBroadcastStream().map((event) {});
}
