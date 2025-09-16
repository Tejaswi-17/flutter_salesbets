import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '/services/onboarding.dart';
import 'screens/home_screen.dart';
import 'services/firebase_service.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await FirebaseService.init(); // sets up firebase
  runApp(SalesBetsApp());
}


class SalesBetsApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => FirebaseService.instance),
      ],
      child: MaterialApp(
        title: 'SalesBets (Demo)',
        theme: ThemeData.dark().copyWith(
          colorScheme: ColorScheme.dark().copyWith(primary: Colors.tealAccent),
          scaffoldBackgroundColor: Color(0xFF0F1115),
        ),
        home: Consumer<FirebaseService>(
          builder: (context, fs, _) {
            return fs.hasSeenOnboarding ? HomeScreen() : OnboardingScreen();
          },
        ),
      ),
    );
  }
}