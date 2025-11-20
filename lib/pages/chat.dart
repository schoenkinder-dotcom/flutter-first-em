import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/services.dart';

class Chat extends StatefulWidget {
  static const String chat_Route = 'chat';

  const Chat({super.key});

  @override
  State<Chat> createState() => _ChatState();
}

class _ChatState extends State<Chat> {
  final _firestore = FirebaseFirestore.instance;
  final _auth = FirebaseAuth.instance;

  late User signedInUser;
  String? messageText;

  @override
  void initState() {
    super.initState();
    getCurruntUser();
  }

  void getCurruntUser() {
    try {
      final user = _auth.currentUser;
      if (user != null) {
        signedInUser = user;
        print(signedInUser.email);
      }
    } catch (e) {
      print(e);
    }
  }

  void messgesStreams() async {
    await for (var snapshot in _firestore.collection('messages').snapshots()) {
      for (var message in snapshot.docs) {
        print(message.data());
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 196, 225, 8),
        title: Row(
          children: [
            Image.asset(
              'images/2.png',
              height: 25,
            ),
            const SizedBox(width: 10),
            const Text(   // FIXED: كان في Text مش constant
              "e-ami",
              style: TextStyle(
                fontFamily: 'Pacifico',
                fontSize: 30,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () {
              _auth.signOut();
              Navigator.pop(context);
            },
            icon: const Icon(Icons.close), // FIXED: لازم const
          )
        ],
      ),
      body: SafeArea(
        child: Container(
          color: Colors.amberAccent,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              StreamBuilder<QuerySnapshot>(
                stream: _firestore.collection('messages').snapshots(),
                builder: (context, snapshot) {
                  
                  List<MessageLine> messageWidgets = []; // FIXED: اسم الكلاس كبير M

                  if (!snapshot.hasData) {
                    return const Center(
                      child: CircularProgressIndicator(
                        backgroundColor: Color.fromARGB(255, 196, 225, 8),
                      ),
                    );
                  }

                  final messages = snapshot.data!.docs;

                  for (var message in messages) {
                    final messageText = message.get('text'); // FIXED: كان text مش موجود لأنك كنت بتعمل test تحت
                    final messageSender = message.get('sender');

                    final messageWidget = MessageLine(
                      sender: messageSender,
                      text: messageText,
                    );

                    messageWidgets.add(messageWidget); // FIXED: انت كنت ناسي تضيفه!!
                  }

                  return Expanded(
                    child: ListView(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 20,
                      ),
                      children: messageWidgets,
                    ),
                  );
                },
              ),

              // INPUT AREA
              Container(
                color: Colors.white,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                      child: TextField(
                        onChanged: (value) {
                          messageText = value;
                        },
                        decoration: const InputDecoration(
                          contentPadding: EdgeInsets.symmetric(
                              vertical: 10, horizontal: 20),
                          hintText: 'write your message here',
                          border: InputBorder.none,
                        ),
                      ),
                    ),

                    TextButton(
                      onPressed: () {
                        _firestore.collection('messages').add({
                          'text': messageText, // FIXED: كنت كاتب 'test'
                          'sender': signedInUser.email,
                          'time': FieldValue.serverTimestamp(), // FIXED: إضافة وقت الترتيب
                        });
                      },
                      child: const Icon(
                        Icons.send,
                        size: 40,
                      ), // FIXED: لازم const
                    )
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class MessageLine extends StatelessWidget {
  const MessageLine({super.key, this.text, this.sender});

  final String? sender;
  final String? text;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text('$sender')
        Padding(
          padding: const EdgeInsets.all(10.0),
          child: Text(
            '$text -',
            style: const TextStyle(
              fontFamily: 'Pacifico',
              fontSize: 15,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
        ),
      ],
    );
  }
}
