import 'dart:async';
import 'dart:js_interop';
import 'package:web/web.dart' as web;

Timer? notificationTimer;
DateTime? scheduledTime;
String? lastNotificationDate;

Future<void> initializeWebNotifications() async {}

Future<void> requestWebPermission() async {
  if (web.Notification.permission != 'granted') {
    await web.Notification.requestPermission().toDart;
  }
}

Future<void> scheduleWebNotification(int hour, int minute) async {
  final now = DateTime.now();

  scheduledTime = DateTime(
    now.year,
    now.month,
    now.day,
    hour,
    minute,
  );

  if (scheduledTime!.isBefore(now)) {
    scheduledTime = scheduledTime!.add(
      const Duration(days: 1),
    );
  }

  lastNotificationDate = null;
  notificationTimer?.cancel();

  notificationTimer = Timer.periodic(
    const Duration(seconds: 5),
        (timer) {
      final currentTime = DateTime.now();

      if (!currentTime.isBefore(scheduledTime!) &&
          lastNotificationDate !=
              '${currentTime.year}-${currentTime.month}-${currentTime.day}') {
        if (web.Notification.permission == 'granted') {
          web.Notification('Време е за нов рецепт!');

          lastNotificationDate =
          '${currentTime.year}-${currentTime.month}-${currentTime.day}';

          scheduledTime = scheduledTime!.add(
            const Duration(days: 1),
          );
        }
      }
    },
  );
}