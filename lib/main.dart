import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:classy_reservation_beta/presentation/screens/auth/splash_screen.dart';
import 'package:classy_reservation_beta/core/theme/app_theme.dart';
import 'firebase_options.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:classy_reservation_beta/data/dataSources/remote/auth_service.dart';
// import 'package:classy_reservation_beta/data/dataSources/remote/restaurant_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  // Set system UI overlay style for dark theme
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
      systemNavigationBarColor: Color(0xFF121212),
      systemNavigationBarIconBrightness: Brightness.light,
    ),
  );

  runApp(const ProviderScope(child: ClassyReservationsApp()));
}

class ClassyReservationsApp extends StatelessWidget {
  const ClassyReservationsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Classy Reservations',
      theme: AppTheme.darkTheme,
      debugShowCheckedModeBanner: false,
      home: const SplashScreen(),
    );
  }
}
