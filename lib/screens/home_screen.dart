import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sales_bets/screens/live_screen.dart';

import '../services/firebase_service.dart';
import '../widgets/team_card.dart';


class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final fs = Provider.of<FirebaseService>(context);
    return Scaffold(
      appBar: AppBar(title: Text('SalesBets')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Container(
              height: 160,
              child: StreamBuilder<QuerySnapshot>(
                stream: FirebaseFirestore.instance.collection('teams').orderBy('followersCount', descending: true).limit(8).snapshots(),
                builder: (context, snap) {
                  if (!snap.hasData) return Center(child: CircularProgressIndicator());
                  final docs = snap.data!.docs;
                  return ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: docs.length,
                    itemBuilder: (context, i) => TeamCard.fromDoc(docs[i]),
                  );
                },
              ),
            ),
          ),
          const SizedBox(height: 60),
          Expanded(
            child: StreamBuilder<QuerySnapshot>(
              stream: fs.streamActiveEvents(),
              builder: (context, snap) {
                if (!snap.hasData) return Center(child: CircularProgressIndicator());
                final events = snap.data!.docs;
                if (events.isEmpty) return Center(child: Text('No live events'));
                return ListView.builder(
                  itemCount: events.length,
                  itemBuilder: (context, i) {
                    final e = events[i];
                    return ListTile(
                      title: Text(e['title'] ?? 'Event'),
                      subtitle: Text('Starts ${e['startTime'] ?? ''}'),
                      trailing: Icon(Icons.play_circle),
                      // onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => Placeholder())),
                    );
                  },
                );
              },
            ),
          )
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: [
          BottomNavigationBarItem(backgroundColor : Colors.white, icon: Icon(Icons.home, color: Colors.black,), label: 'Home'),
          BottomNavigationBarItem(backgroundColor : Colors.white, icon: Icon(Icons.group, color: Colors.black), label: 'Teams'),
          BottomNavigationBarItem(backgroundColor : Colors.white, icon: Icon(Icons.live_tv, color: Colors.black), label: 'Live'),
          BottomNavigationBarItem(backgroundColor : Colors.white, icon: Icon(Icons.person, color: Colors.black), label: 'Profile'),
        ],
        currentIndex: 0,
        onTap: (idx) {
          if (idx == 2) {
            Navigator.push(context, MaterialPageRoute(builder: (_)=> LiveScreen(streamUrl: 'https://www.youtube.com/watch?v=wNsTnSTMmoo')));
          }
        },
      ),
    );
  }
}