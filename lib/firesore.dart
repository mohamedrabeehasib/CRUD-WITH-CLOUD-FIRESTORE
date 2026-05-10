import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class Firesore {
  final _firestore = FirebaseFirestore.instance.collection('chatting');

  // save data
  void saveMessage(String message, BuildContext context) => _firestore.add({
    'message': message,
    'time': TimeOfDay.now().format(context).toString(),
  });

  // updateMessage
  void updataMessage(String id, String message, BuildContext context) =>
      _firestore.doc(id).update({
        'message': message,
        'time': TimeOfDay.now().format(context).toString(),
      });

  //deleteMessage
  void deleteMessage(String id) => _firestore.doc(id).delete();

  // display data
  Stream<QuerySnapshot> getMessageStream() =>
      _firestore.orderBy('time', descending: false).snapshots();
}
