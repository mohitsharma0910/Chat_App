import 'package:flutter/material.dart';
import 'package:new_chat_application/CustomUI/AvtarCard.dart';
import 'package:new_chat_application/CustomUI/ContactCard.dart';
import 'package:new_chat_application/Model/ChatModel.dart';

class CreateGroup extends StatefulWidget {
  CreateGroup({Key? key}) : super(key: key);

  @override
  _CreateGroupState createState() => _CreateGroupState();
}

class _CreateGroupState extends State<CreateGroup> {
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

  List<ChatModel> groupmember = [];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "New Group",
              style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
            ),
            Text("Add participants", style: TextStyle(fontSize: 13)),
          ],
        ),
        actions: [
          IconButton(icon: Icon(Icons.search, size: 26), onPressed: () {}),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Color(0xFF128C7E),
        onPressed: () {},
        child: Icon(Icons.arrow_forward),
      ),
      body: Stack(
        children: [
          ListView.builder(
            itemCount: contacts.length + 1,
            itemBuilder: (context, index) {
              if (index == 0) {
                return Container(height: groupmember.isNotEmpty ? 90 : 10);
              }
              return InkWell(
                onTap: () {
                  setState(() {
                    if (contacts[index - 1].select == true) {
                      groupmember.remove(contacts[index - 1]);
                      contacts[index - 1].select = false;
                    } else {
                      groupmember.add(contacts[index - 1]);
                      contacts[index - 1].select = true;
                    }
                  });
                },
                child: ContactCard(contact: contacts[index - 1]),
              );
            },
          ),
          groupmember.isNotEmpty
              ? Align(
                alignment: Alignment.topCenter,
                child: Column(
                  children: [
                    Container(
                      height: 75,
                      color: Colors.white,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: contacts.length,
                        itemBuilder: (context, index) {
                          if (contacts[index].select == true) {
                            return InkWell(
                              onTap: () {
                                setState(() {
                                  groupmember.remove(contacts[index]);
                                  contacts[index].select = false;
                                });
                              },
                              child: AvatarCard(chatModel: contacts[index]),
                            );
                          }
                          return Container();
                        },
                      ),
                    ),
                    Divider(thickness: 1),
                  ],
                ),
              )
              : Container(),
        ],
      ),
    );
  }
}
