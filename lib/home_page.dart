import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firestore/cores.dart';
import 'package:firestore/firesore.dart';
import 'package:firestore/message_item.dart';
import 'package:firestore/widgets/fav_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final firestore = Firesore();
  final messageController = TextEditingController();
  final editcController = TextEditingController();

  // open dialog
  void openDilaog({required String id}) => showDialog(
    barrierDismissible: false,
    context: context,
    builder: (context) => AlertDialog(
      content: FavField(
        hint: editcController.text,
        prefix: chatting,
        controller: editcController,
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(
            'cancel',
            style: abeezee.copyWith(fontSize: 18, color: pink),
          ),
        ),
        TextButton(
          onPressed: () => {
            firestore.updataMessage(id, editcController.text, context),
            Navigator.pop(context),
          },

          child: Text(
            'update',
            style: abeezee.copyWith(fontSize: 18, color: purple),
          ),
        ),
      ],
    ),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        title: Text(
          'CLOUD FIRESTORE',
          style: abeezee.copyWith(fontSize: 22, color: pink, fontWeight: bold),
        ),
        centerTitle: true,
        backgroundColor: bgColor,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Center(
          child: Column(
            children: [
              Expanded(
                child: StreamBuilder<QuerySnapshot>(
                  stream: firestore.getMessageStream(),
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return Center(child: CircularProgressIndicator());
                    }
                    return ListView.builder(
                      itemCount: snapshot.data!.docs.length,
                      itemBuilder: (context, index) {
                        return Slidable(
                          startActionPane: ActionPane(
                            motion: StretchMotion(),
                            children: [
                              SlidableAction(
                                flex: 3,
                                backgroundColor: pink,
                                borderRadius: BorderRadius.circular(15),
                                icon: Icons.delete,
                                label: 'delete',
                                onPressed: (context) => firestore.deleteMessage(
                                  snapshot.data!.docs[index].id,
                                ),
                              ),

                              SlidableAction(
                                label: 'update',
                                flex: 4,
                                backgroundColor: purple,
                                borderRadius: BorderRadius.circular(15),
                                icon: Icons.done,
                                onPressed: (context) => {
                                  editcController.text =
                                      snapshot.data!.docs[index]['message'],
                                  openDilaog(id: snapshot.data!.docs[index].id),
                                },
                              ),
                            ],
                          ),
                          child: MessageItem(
                            text: snapshot.data!.docs[index]['message'],
                            time: snapshot.data!.docs[index]['time'].toString(),
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
              Row(
                children: [
                  Expanded(
                    child: FavField(
                      hint: 'message',
                      prefix: chatting,
                      controller: messageController,
                    ),
                  ),
                  IconButton(
                    onPressed: () => {
                      firestore.saveMessage(
                        messageController.text.trim(),
                        context,
                      ),
                      messageController.clear(),
                    },
                    icon: Image.asset(message, height: 25),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
