import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/firebase_service.dart';


class OnboardingScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final fs = Provider.of<FirebaseService>(context, listen: false);
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 30),
              Text('Welcome to SalesBets', style: Theme.of(context).textTheme.headlineMedium),
              SizedBox(height: 12),
              Text('Bet on teams, win rewards — but you never lose the credits you stake.'),
              Spacer(),
              ElevatedButton(
                onPressed: () async {
                  fs.hasSeenOnboarding = true;
                  await fs.signInAnonymously();
                  fs.notifyListeners();
                },
                child: Text('Get started'),
              )
            ],
          ),
        ),
      ),
    );
  }
}