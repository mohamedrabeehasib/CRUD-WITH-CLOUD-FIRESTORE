import 'package:firestore/cores.dart';
import 'package:flutter/material.dart';

class MessageItem extends StatelessWidget {
  const MessageItem({super.key, required this.text, required this.time});
  final String text;
  final String time;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 5),
      padding: EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: light,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          Text(text, style: abeezee.copyWith(fontSize: 16, color: pink)),
          Spacer(),
          Text(time, style: abeezee.copyWith(fontSize: 10, color: grey)),
        ],
      ),
    );
  }
}
