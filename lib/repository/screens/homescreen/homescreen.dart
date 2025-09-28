import 'package:chatroom_trial/domain/services/firebase/chatservices/chatservices.dart';
import 'package:chatroom_trial/repository/screens/chatpage/chatpage.dart';
import 'package:chatroom_trial/repository/screens/widgets/drawer/drawer.dart';
import 'package:chatroom_trial/repository/screens/widgets/usertile/usertile.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class Homescreen extends StatefulWidget {
  const Homescreen({super.key});
  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {
  final Chatservices _chatservices = Chatservices();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Drawer1(),
      appBar: AppBar(title: Text("Home")),
      body: _buildUserList(),
    );
  }

  Widget _buildUserList() {
    return StreamBuilder(
      stream: _chatservices.getChats(),
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return Text(snapshot.error.toString());
        }

        if (snapshot.connectionState == ConnectionState.waiting) {
          return CircularProgressIndicator();
        }
        return ListView(
          children:
              snapshot.data!
                  .map<Widget>(
                    (userData) => _buildUserListItems(userData, context),
                  )
                  .toList(),
        );
      },
    );
  }

  Widget _buildUserListItems(
    Map<String, dynamic> userData,
    BuildContext context,
  ) {
    if (userData['email'] != FirebaseAuth.instance.currentUser!.email) {
      return Usertile(
        text: userData['email'],
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder:
                  (context) => Chatpage(
                    receiverEmail: userData['email'],
                    receiverID: userData['uid'],
                  ),
            ),
          );
        },
      );
    }
    return Container();
  }
}
