import 'package:flutter/material.dart';
import '../widgets/live_player_placeholder.dart';


class LiveScreen extends StatelessWidget {
  final String streamUrl;
  LiveScreen({required this.streamUrl});


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Live Stream')),
      body: Stack(
        children: [
          LivePlayerPlaceholder(url: streamUrl),
// Chat overlay, simplified
          Positioned(
            right: 12,
            top: 60,
            bottom: 80,
            width: 280,
            child: Container(
              decoration: BoxDecoration(color: Colors.black45, borderRadius: BorderRadius.circular(12)),
              child: Column(
                children: [
                  Expanded(child: Center(child: Text('Chat will appear here (use Firestore collections)'))),
                  TextField(decoration: InputDecoration(hintText: 'Say something'))
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}