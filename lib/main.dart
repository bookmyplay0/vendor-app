import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:futsal_arena_vendor/api/firebase_api.dart';
import 'package:futsal_arena_vendor/providers/add_field_provider.dart';
import 'package:futsal_arena_vendor/providers/auth_provider.dart';
import 'package:futsal_arena_vendor/providers/chat_provider.dart';
import 'package:futsal_arena_vendor/providers/dashboard_provider.dart';
import 'package:futsal_arena_vendor/providers/generate_qr_provider.dart';
import 'package:futsal_arena_vendor/providers/gmap_provider.dart';
import 'package:futsal_arena_vendor/providers/my_fields_provider.dart';
import 'package:futsal_arena_vendor/providers/offline_booking_provider.dart';
import 'package:futsal_arena_vendor/providers/roles_provider.dart';
import 'package:futsal_arena_vendor/providers/time_period_provider.dart';
import 'package:futsal_arena_vendor/providers/time_provider.dart';
import 'package:futsal_arena_vendor/providers/user_provider.dart';
import 'package:futsal_arena_vendor/providers/vendor_bookings_provider.dart';
import 'package:futsal_arena_vendor/providers/vendor_profile_provider.dart';
import 'package:futsal_arena_vendor/providers/wallet_transaction_provider.dart';
import 'package:futsal_arena_vendor/utils/shared_preferences.dart';
import 'package:futsal_arena_vendor/view/myvendor/my_vendor_provider.dart';
import 'package:futsal_arena_vendor/view/splash_screen.dart';
import 'package:futsal_arena_vendor/view/staff/service/staff_provider.dart';
import 'package:provider/provider.dart';
import 'package:futsal_arena_vendor/providers/event_provider.dart';
import 'package:futsal_arena_vendor/providers/field_provider.dart';
import 'package:futsal_arena_vendor/providers/ongoing_match_provider.dart';
import './providers/booking_provider.dart';
import './utils/size_config.dart';
import 'firebase_notification_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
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
  final FirebaseNotificationService _notificationService = FirebaseNotificationService();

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
