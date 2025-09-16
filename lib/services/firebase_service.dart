import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';


class FirebaseService extends ChangeNotifier {
  static FirebaseService? _instance;
  static FirebaseService get instance => _instance!;
  static bool get initialized => _instance != null;


  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _db = FirebaseFirestore.instance;


  bool hasSeenOnboarding = false; // for demo only


  FirebaseService._();


  static Future<void> init() async {
    await Firebase.initializeApp();
    _instance ??= FirebaseService._();
  }


  FirebaseService._internal() : this._();


  Future<void> signInAnonymously() async {
    await _auth.signInAnonymously();
    notifyListeners();
  }


  Stream<QuerySnapshot> streamActiveEvents() {
    return _db.collection('events').where('status', isEqualTo: 'live').snapshots();
  }


  Future<void> placeNoLossBet({required String userId, required String teamId, required String eventId, required double stake}) async {
// The 'no-loss' rule: we DO NOT deduct from user's credits on place. We record the bet and the stake value.
    final betRef = _db.collection('bets').doc();
    await betRef.set({
      'userId': userId,
      'teamId': teamId,
      'eventId': eventId,
      'stake': stake,
      'status': 'pending',
      'placedAt': FieldValue.serverTimestamp(),
    });
  }


// Simulate resolving bets (admin side or Cloud Function typically)
  Future<void> resolveBet(String betId, String result) async {
    await _db.collection('bets').doc(betId).update({'status': result});
  }
}