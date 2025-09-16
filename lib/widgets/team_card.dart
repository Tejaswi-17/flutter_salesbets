import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';


class TeamCard extends StatelessWidget {
  final String id;
  final String name;
  final String avatar;
  final int followers;


  TeamCard({required this.id, required this.name, required this.avatar, required this.followers});


  factory TeamCard.fromDoc(QueryDocumentSnapshot doc) {
    return TeamCard(
      id: doc.id,
      name: doc['name'] ?? 'Team',
      avatar: doc['logoUrl'] ?? '',
      followers: doc['followersCount'] ?? 0,
    );
  }


  @override
  Widget build(BuildContext context) {
    return Container(
      width: 150,
      margin: EdgeInsets.all(8),
      padding: EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white10,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          CircleAvatar(radius: 28, backgroundImage: avatar.isEmpty ? null : NetworkImage(avatar), child: avatar.isEmpty ? Icon(Icons.group) : null),
          SizedBox(height: 8),
          Text(name, overflow: TextOverflow.ellipsis),
          SizedBox(height: 6),
          Text('$followers followers', style: TextStyle(fontSize: 12, color: Colors.white60)),
        ],
      ),
    );
  }
}