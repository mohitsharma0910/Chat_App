import 'package:flutter/material.dart';
import 'package:new_chat_application/CustomUI/ButtonCard.dart';
import 'package:new_chat_application/Model/ChatModel.dart';
import 'package:new_chat_application/Screens/CreateGroup.dart';

class SelectContact extends StatefulWidget {
  SelectContact({Key? key}) : super(key: key);

  @override
  _SelectContactState createState() => _SelectContactState();
}

class _SelectContactState extends State<SelectContact> {
  @override
  Widget build(BuildContext context) {
    List<ChatModel> contacts = [
      ChatModel(
        name: "Dev Stack",
        status: "A full stack developer",
        icon: '',
        isGroup: false,
        time: '10:00 AM',
        currentMessage: '',
        id: 1,
      ),
      ChatModel(
        name: "Balram",
        status: "Flutter Developer...........",
        icon: '11:30 AM',
        isGroup: false,
        time: '',
        id: 2,
        currentMessage: "Let's build something!",
      ),
      ChatModel(
        name: "Saket",
        status: "Web developer...",
        icon: '',
        isGroup: false,
        time: '12:15 PM',
        id: 3,
        currentMessage: 'Working on frontend',
      ),
      ChatModel(
        name: "Bhanu Dev",
        status: "App developer....",
        icon: '',
        isGroup: false,
        time: "01:45 PM",
        currentMessage: "New app release",
        id: 4,
      ),
      ChatModel(
        name: "Collins",
        status: "React developer..",
        icon: '',
        isGroup: false,
        time: "02:00 PM",
        currentMessage: "Using hooks",
        id: 5,
      ),
      ChatModel(
        name: "Kishor",
        status: "Full Stack Web",
        icon: '',
        isGroup: false,
        time: "03:00 PM",
        currentMessage: "Backend ready",
        id: 6,
      ),
      ChatModel(
        name: "Testing1",
        status: "Example work",
        icon: '',
        isGroup: false,
        time: "04:00 PM",
        currentMessage: "Testing feature",
        id: 7,
      ),
      ChatModel(
        name: "Testing2",
        status: "Sharing is caring",
        icon: '',
        isGroup: false,
        time: "05:00 PM",
        currentMessage: "Shared the file",
        id: 8,
      ),
      ChatModel(
        name: "Divyanshu",
        status: ".....",
        icon: '',
        isGroup: false,
        time: "06:00 PM",
        currentMessage: "Just checking",
        id: 9,
      ),
      ChatModel(
        name: "Helper",
        status: "Love you Mom Dad",
        icon: '',
        isGroup: false,
        time: "07:00 PM",
        currentMessage: "You're welcome!",
        id: 10,
      ),
      ChatModel(
        name: "Tester",
        status: "I find the bugs",
        icon: '',
        isGroup: false,
        time: "08:00 PM",
        currentMessage: "Bug fixed",
        id: 11,
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Select Contact",
              style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
            ),
            Text("256 contacts", style: TextStyle(fontSize: 13)),
          ],
        ),
        actions: [
          IconButton(icon: Icon(Icons.search, size: 26), onPressed: () {}),
          PopupMenuButton<String>(
            padding: EdgeInsets.all(0),
            onSelected: (value) {
              print(value);
            },
            itemBuilder: (BuildContext contesxt) {
              return [
                PopupMenuItem(
                  child: Text("Invite a friend"),
                  value: "Invite a friend",
                ),
                PopupMenuItem(child: Text("Contacts"), value: "Contacts"),
                PopupMenuItem(child: Text("Refresh"), value: "Refresh"),
                PopupMenuItem(child: Text("Help"), value: "Help"),
              ];
            },
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: contacts.length + 2,
        itemBuilder: (context, index) {
          if (index == 0) {
            return InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (builder) => CreateGroup()),
                );
              },
              child: ButtonCard(icon: Icons.group, name: "New group"),
            );
          } else if (index == 1) {
            return ButtonCard(icon: Icons.person_add, name: "New contact");
          }
          //return ContactCard(contact: contacts[index - 2]);
        },
      ),
    );
  }
}
