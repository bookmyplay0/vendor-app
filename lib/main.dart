import 'package:RegisterMyPlayOwner/providers/add_field_provider.dart';
import 'package:RegisterMyPlayOwner/providers/auth_provider.dart';
import 'package:RegisterMyPlayOwner/providers/chat_provider.dart';
import 'package:RegisterMyPlayOwner/providers/dashboard_provider.dart';
import 'package:RegisterMyPlayOwner/providers/event_provider.dart';
import 'package:RegisterMyPlayOwner/providers/field_provider.dart';
import 'package:RegisterMyPlayOwner/providers/generate_qr_provider.dart';
import 'package:RegisterMyPlayOwner/providers/gmap_provider.dart';
import 'package:RegisterMyPlayOwner/providers/my_fields_provider.dart';
import 'package:RegisterMyPlayOwner/providers/offline_booking_provider.dart';
import 'package:RegisterMyPlayOwner/providers/ongoing_match_provider.dart';
import 'package:RegisterMyPlayOwner/providers/roles_provider.dart';
import 'package:RegisterMyPlayOwner/providers/time_period_provider.dart';
import 'package:RegisterMyPlayOwner/providers/time_provider.dart';
import 'package:RegisterMyPlayOwner/providers/user_provider.dart';
import 'package:RegisterMyPlayOwner/providers/vendor_bookings_provider.dart';
import 'package:RegisterMyPlayOwner/providers/vendor_profile_provider.dart';
import 'package:RegisterMyPlayOwner/providers/wallet_transaction_provider.dart';
import 'package:RegisterMyPlayOwner/utils/shared_preferences.dart';
import 'package:RegisterMyPlayOwner/view/myvendor/my_vendor_provider.dart';
import 'package:RegisterMyPlayOwner/view/splash_screen.dart';
import 'package:RegisterMyPlayOwner/view/staff/service/staff_provider.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import './providers/booking_provider.dart';
import './utils/size_config.dart';
import 'firebase_notification_service.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  await UserSimplePreference.init(); // Load prefs once

  // await FirebaseApi().initNotifications();
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
            create: (BuildContext context) => FieldProvider()),
        ChangeNotifierProvider(
            create: (BuildContext context) => EventProvider()),
        ChangeNotifierProvider(
            create: (BuildContext context) => BookingProvider()),
        ChangeNotifierProvider(
            create: (BuildContext context) => OngoingMatchProvider()),
        ChangeNotifierProvider(
            create: (BuildContext context) => WalletTransactionProvider()),
        ChangeNotifierProvider(
            create: (BuildContext context) => ChatProvider()),
        ChangeNotifierProvider(
            create: (BuildContext context) => AddFieldProvider()),
        ChangeNotifierProvider(
            create: (BuildContext context) => MyFieldsProvider()),
        ChangeNotifierProvider(
            create: (BuildContext context) => TimeProvider()),
        ChangeNotifierProvider(create: (BuildContext context) => QrProvider()),
        ChangeNotifierProvider(
            create: (BuildContext context) => UserProvider()),
        ChangeNotifierProvider(
            create: (BuildContext context) => AuthProvider()),
        ChangeNotifierProvider(
            create: (BuildContext context) => OfflineBookingProvider()),
        ChangeNotifierProvider(
            create: (BuildContext context) => DashboardProvider()),
        ChangeNotifierProvider(
            create: (BuildContext context) => VendorBookingsProvider()),
        ChangeNotifierProvider(
            create: (BuildContext context) => RoleProvider()),
        ChangeNotifierProvider(
            create: (BuildContext context) => TimePeriodProvider()),
        ChangeNotifierProvider(
            create: (BuildContext context) => VendorProfileProvider()),
        ChangeNotifierProvider(
            create: (BuildContext context) => ProviderMaps()),
        ChangeNotifierProvider(
            create: (BuildContext context) => StaffProvider()),
        ChangeNotifierProvider(
            create: (BuildContext context) => MyVendorProvider()),
      ],
      child: MaterialApp(
        title: 'Futsal Arena Vendor',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          useMaterial3: true,
        ),
        debugShowCheckedModeBanner: false,
        home: const MyApp(),
      ),
    ),
  );
}

class MyApp extends StatefulWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final FirebaseNotificationService _notificationService =
      FirebaseNotificationService();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _notificationService.initNotifications(context); // Pass context here
    });
  }

  @override
  Widget build(BuildContext context) {
    SizeConfig().init(context);
    return const SplashScreen();
  }
}
