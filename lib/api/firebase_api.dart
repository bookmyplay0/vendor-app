import 'package:firebase_messaging/firebase_messaging.dart';

Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  print("Handling a background message: ${message.messageId}");
}


class FirebaseApi {
  final _firebaseMessaging = FirebaseMessaging.instance;
  Future<void> initNotifications() async {

    FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
    // For iOS request permission first.
    await _firebaseMessaging
        .requestPermission(
      alert: true,
      announcement: false,
      badge: true,
      carPlay: false,
      criticalAlert: false,
      provisional: false,
      sound: true,
    )
        .then((value) {
      print('User granted permission');
    }).catchError((onError) {
      print('User declined permission');
    });
    final fCMToken = await _firebaseMessaging.getToken();
    print('Token:$fCMToken');


    FirebaseMessaging.onBackgroundMessage(handleBackgroundMessage);
  }
}

Future<void> handleBackgroundMessage(RemoteMessage message) async {
  print('Handling a background message ${message.messageId}');
  print(message.data);
  print(message.notification!.title);
  print(message.notification!.body);
}
