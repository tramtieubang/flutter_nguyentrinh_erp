import 'package:flutter/material.dart';

class NotificationEvent {
  static final ValueNotifier<int> refresh = ValueNotifier(0);

  static void notify() {
    refresh.value++;
  }
}
