import 'package:flutter/services.dart';

class BatteryLevelStream {
  static const EventChannel _eventChannel = EventChannel(
    'battery_level_stream',
  );

  Stream<int> get batteryLevelStream {
    return _eventChannel.receiveBroadcastStream().map((event) => event as int);
  }
}
