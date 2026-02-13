import 'package:flutter/material.dart';
import 'package:new_chat_application/Model/ChatModel.dart';
import 'package:new_chat_application/Pages/CameraPage.dart';
import 'package:new_chat_application/Pages/ChatePage.dart';

import 'PaperExcel.dart';
import 'make notes.dart';

class Homescreen extends StatefulWidget {
  Homescreen({Key? key, required this.chatmodels, required this.sourchat})
    : super(key: key);

  final List<ChatModel> chatmodels;
  final ChatModel sourchat;

  @override
  _HomescreenState createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen>
    with SingleTickerProviderStateMixin {
  late TabController _controller;
  @override
  void initState() {
    super.initState();
    _controller = TabController(length: 4, vsync: this, initialIndex: 1);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Make Friends"),
        actions: [
          IconButton(icon: Icon(Icons.search), onPressed: () {}),
          IconButton(
            icon: Icon(Icons.camera_alt),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => CameraPage()),
              );
            },
          ),
          PopupMenuButton<String>(
            onSelected: (value) {
              print(value); //with their values
              if (value == "Starred messages") {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const PaperToExcelPage(),
                  ),
                );
              } else if (value == "New broadcast") {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder:
                        (context) =>
                            const NotePage(), // <-- Navigate to NotePage
                  ),
                );
              }
            },
            itemBuilder: (BuildContext context) {
              return [
                const PopupMenuItem(
                  value: "New group",
                  child: Text("New group"),
                ),
                const PopupMenuItem(
                  value: "New broadcast",
                  child: Text("New broadcast"),
                ),
                const PopupMenuItem(
                  value: "Whatsapp Web",
                  child: Text("Whatsapp Web"),
                ),
                const PopupMenuItem(
                  value: "Starred messages",
                  child: Text("Starred messages"),
                ),
                const PopupMenuItem(value: "Settings", child: Text("Settings")),
              ];
            },
          ),
        ],
        bottom: TabBar(
          controller: _controller,
          indicatorColor: Colors.white,
          tabs: [
            //Tab(icon: Icon(Icons.camera_alt)),
            Tab(text: "CHATS"),
            Tab(text: "STATUS"),
            Tab(text: "CALLS"),
          ],
        ),
      ),
      body: TabBarView(
        controller: _controller,
        children: [
          // CameraPage(),
          ChatPage(chatmodels: widget.chatmodels, sourchat: widget.sourchat),
          //if hide downside texts then while click on 'STATUS , CALLS' only CHATS page is showing
          Text("STATUS"),
          Text("Calls"),
        ],
      ),
    );
  }
}
