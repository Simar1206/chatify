import 'package:chatify/themes/const_colors.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class Chatroompage extends StatefulWidget {
  final String reciever_email;
  final String reciever_name;
  const Chatroompage({
    required this.reciever_email,
    required this.reciever_name,
    super.key,
  });

  @override
  State<Chatroompage> createState() => _ChatroompageState();
}

class _ChatroompageState extends State<Chatroompage> {
  //*text editting controller for textfields
  final messagecontroller = TextEditingController();

  final _currentUser = FirebaseAuth.instance.currentUser;

  //*generate the same chatRoomId for the same two users:
  String GenChatRoomId(String user1, String user2) {
    if ((user1.compareTo(user2)) < 0) {
      return "${user1}_$user2";
    } else {
      return "${user2}_$user1";
    }
  }

  //*function to send Message

  Future<void> SendMessage({
    required String reciever_email,
    required String reciever_name,
    required String message,
  }) async {
    //*get current user
    final _currentUserEmail = FirebaseAuth.instance.currentUser!.email!;
    //*generate chat room id dynamically
    final ChatRoomId = GenChatRoomId(reciever_email, _currentUserEmail);

    //* defined list of what message will contain:
    final messageData = {
      'sender': _currentUserEmail,
      'User_name': _currentUser!.displayName,
      'reciever_email': reciever_email,
      'reciever_name': reciever_name,
      'message': message,
      'timestamp': FieldValue.serverTimestamp(),
    };

    //*add the message Data format to the sub collection message
    await FirebaseFirestore.instance
        .collection('Chat')
        .doc(ChatRoomId)
        .collection('message')
        .add(messageData);
  }

  //*Real time messages
  Stream<QuerySnapshot> getMessages() {
    final senderEmail = FirebaseAuth.instance.currentUser!.email!;
    final recieverName = widget.reciever_name;
    final recieverEmail = widget.reciever_email;
    final chatRoomId = GenChatRoomId(senderEmail, recieverEmail);

    return FirebaseFirestore.instance
        .collection('Chat')
        .doc(chatRoomId)
        .collection('message')
        .orderBy('timestamp', descending: false)
        .snapshots();
  }

  @override
  Widget build(BuildContext context) {
    final _currentUserEmail = FirebaseAuth.instance.currentUser!.email!;
    final _currentUser = FirebaseAuth.instance.currentUser;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: ConstColors.PrimaryColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(20),
        ),
        elevation: 10,
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.video_call_outlined),
            color: Colors.white,
          ),
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.phone_outlined),
            color: Colors.white,
          ),
          IconButton(
            onPressed: () {
              Get.toNamed('/settings');
            },
            icon: Icon(Icons.menu, color: Colors.white),
          ),
        ],

        title: Text(
          widget.reciever_name,
          style: Theme.of(context).textTheme.headlineLarge,
        ),

        leading: IconButton(
          onPressed: () {
            Get.toNamed('/all_users_screen');
          },
          icon: Icon(Icons.arrow_back_ios_new, color: Colors.white),
        ),
      ),
      bottomSheet: Container(
        decoration: BoxDecoration(color: ConstColors.SecondaryColor),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 24.0, horizontal: 10),
          child: Row(
            children: [
              Expanded(
                //* textfield
                child: TextField(
                  style: TextStyle(color: Colors.white),
                  controller: messagecontroller,
                  decoration: InputDecoration(
                    hintText: 'Message',
                    hintStyle: TextStyle(color: Colors.white),

                    suffixIcon: Icon(Icons.camera_alt_outlined),
                    suffixIconColor: Colors.white,
                    prefixIcon: Icon(Icons.sticky_note_2_outlined),
                    prefixIconColor: Colors.white,

                    filled: true,
                    fillColor: ConstColors.PrimaryColor,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(25),
                      borderSide: BorderSide(color: ConstColors.PrimaryColor),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 5),

              //*Textbutton
              Container(
                decoration: BoxDecoration(
                  color: ConstColors.PrimaryColor,
                  borderRadius: BorderRadius.circular(100),
                ),
                child: TextButton(
                  //*define the message controller here:
                  onPressed: () async {
                    final msgcontroller = messagecontroller.text.trim();
                    if (msgcontroller.isNotEmpty) {
                      await SendMessage(
                        reciever_name: widget.reciever_name,
                        reciever_email: widget.reciever_email,
                        message: msgcontroller,
                      );
                      messagecontroller.clear();
                    }
                  },
                  child: Icon(Icons.send, color: Colors.white, size: 23),
                ),
              ),
            ],
          ),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 70.0),
              child: Container(
                padding: EdgeInsets.symmetric(vertical: 24, horizontal: 5),
                child: StreamBuilder(
                  stream: getMessages(),
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return Center(child: const CircularProgressIndicator());
                    }
                    if (snapshot.hasError) {
                      Get.snackbar('Chat Error', 'Try again in a few moments');
                    }
                    if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                      return const Center(
                        child: Text('No messages yet. Be the first to chat!'),
                      );
                    }

                    //*list of messages that will have the data from the docs
                    final messages = snapshot.data!.docs;

                    return ListView.builder(
                      itemCount: messages.length,

                      itemBuilder: (context, index) {
                        final msg = messages[index];
                        final senderEmail = msg['sender'] as String;
                        final messageText = msg['message'] as String;
                        final messageTime = msg['timestamp'] as Timestamp?;
                        final senderName = msg['User_name'] as String;
                        final isMe = _currentUser?.email == senderEmail;

                        Timestamp? originalDate = messageTime;
                        String HourSecMin = originalDate != null
                            ? DateFormat("hh:mm").format(originalDate.toDate())
                            : 'Unknown';

                        Timestamp? originaldate = messageTime;
                        DateTime DayMonthYear = originaldate!.toDate();

                        bool showDate = false;
                        String formattedDate = '';

                        //* since first message is always at 0
                        if (index == 0) {
                          showDate = true;
                        } else {
                          //* because previous message will always be -1 of the current index
                          final previousMessage = messages[index - 1];

                          final previousTimeStamp =
                              previousMessage['timestamp'] as Timestamp;
                          if (previousTimeStamp != null) {
                            final DateTime previousDate = previousTimeStamp
                                .toDate();
                            if (DayMonthYear.year != previousDate.year ||
                                DayMonthYear.month != previousDate.month ||
                                DayMonthYear.day != previousDate.day) {
                              showDate = true;
                            }
                          }
                        }

                        if (showDate) {
                          formattedDate = DateFormat(
                            'd MMMM yyyy',
                          ).format(DayMonthYear);
                        }

                        return Column(
                          children: [
                            //*yer month day
                            Text(
                              formattedDate,
                              style: Theme.of(context).textTheme.bodyMedium,
                            ),
                            ChatBubble(
                              user_name: isMe ? '' : senderName,
                              // email: sender_email,
                              text: messageText,
                              time: HourSecMin,
                              isMe: isMe,
                            ),
                          ],
                        );
                      },
                    );
                  },
                ),
              ),
            ),
          ),

          //textfeild and send button:
        ],
      ),
    );
  }
}

class ChatBubble extends StatelessWidget {
  final String text, time, user_name;
  //final String email;
  final bool isMe;

  const ChatBubble({
    required this.user_name,
    //required this.email,
    required this.text,
    required this.time,
    required this.isMe,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.all(6),
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: isMe ? Colors.deepPurple[200] : Colors.deepPurple[900],
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: isMe
              ? CrossAxisAlignment.end
              : CrossAxisAlignment.start,
          children: [
            Text(user_name, style: Theme.of(context).textTheme.titleMedium),
            //Text(email, style: const TextStyle(fontWeight: FontWeight.bold)),
            Text(text, style: Theme.of(context).textTheme.bodyMedium),
            Text(
              time,
              style: Theme.of(context).textTheme.labelSmall,
              textAlign: TextAlign.right,
            ),
          ],
        ),
      ),
    );
  }
}
