import 'package:flutter/material.dart';
import 'chat_detail_screen.dart';
import '../models/message_model.dart';

import '../widgets/search_bar.dart';
import '../widgets/tab_item.dart';
import '../widgets/chat_avatar.dart';
import '../widgets/chat_trailing.dart';

class ChatsPage extends StatefulWidget {
  const ChatsPage({super.key});

  @override
  State<ChatsPage> createState() => _ChatsPageState();
}

class _ChatsPageState extends State<ChatsPage> {
  bool isPersonalActive = true;

  final List<Map<String, dynamic>> personalChats = [
    {
      "name": "Bu Inah",
      "msg": "Utang kamu di warung sisa 400k ya",
      "time": "09:10",
      "unread": 1,
      "img": "assets/profilpic/Bu Inah.jpg",
      "messages": [
        Message(
          text: "Utang kamu di warung sisa 400k ya",
          sender: "Bu Inah",
          avatar: "assets/profilpic/Bu Inah.jpg",
          time: "09:00",
          isMe: false,
        ),
      ]
    },
    {
      "name": "Dudung",
      "msg": "Nanti malam kita kumpul ya",
      "time": "10:12",
      "unread": 0,
      "img": "assets/profilpic/Dudung.jpg",
      "messages": [
        Message(
          text: "info kumpulnya kapan nih?",
          sender: "Me",
          avatar: "",
          time: "10:00",
          isMe: true,
        ),
        Message(
          text: "Nanti malam kita kumpul ya",
          sender: "Dudung Mohak",
          avatar: "assets/profilpic/Dudung.jpg",
          time: "10:02",
          isMe: false,
        ),
      ]
    },
    {
      "name": "Nipon",
      "msg": "oke deh, gak apa-apa",
      "time": "Yesterday",
      "unread": 1,
      "img": "assets/profilpic/Nipon.jpg",
      "messages": [
        Message(
          text: "Nanti malem jadi kumpul ya?",
          sender: "Nipon Jepang",
          avatar: "assets/profilpic/Nipon.jpg",
          time: "08:00",
          isMe: false,
        ),
        Message(
          text: "Kata Dudung gak jadi nih",
          sender: "Me",
          avatar: "",
          time: "08:01",
          isMe: true,
        ),
        Message(
          text: "oke deh, gak apa-apa",
          sender: "Nipon Jepang",
          avatar: "assets/profilpic/Nipon.jpg",
          time: "08:02",
          isMe: false,
        ),
      ]
    },
    {
      "name": "Nunung",
      "msg": "waduh slek kah?, oke deh",
      "time": "11:40",
      "unread": 0,
      "img": "assets/profilpic/Nunung.jpg",
      "messages": [
        Message(
          text: "kalo Nipon tanya jawab aja gak jadi kumpul ya",
          sender: "Nunung OVJ",
          avatar: "assets/profilpic/Nunung.jpg",
          time: "11:30",
          isMe: false,
        ),
        Message(
          text: "waduh slek kah?, oke deh",
          sender: "Me",
          avatar: "",
          time: "11:31",
          isMe: true,
        ),
      ]
    },
    {
      "name": "Pak Somat",
      "msg": "Oke pak, saya kabarin",
      "time": "Today",
      "unread": 0,
      "img": "assets/profilpic/Pak Somat.jpg",
      "messages": [
        Message(
          text: "Kabarin ke karang taruna ya, rapat jam 9",
          sender: "Pak Somat",
          avatar: "assets/profilpic/Pak Somat.jpg",
          time: "07:00",
          isMe: false,
        ),
        Message(
          text: "Oke pak, saya kabarin",
          sender: "Me",
          avatar: "",
          time: "07:02",
          isMe: true,
        ),
      ]
    },
  ];

  final List<Map<String, dynamic>> groupChats = [
    {
      "name": "Grup Tanpa Nipon",
      "msg": "Nunung: Jangan sampai mas nipon tau ya",
      "time": "11:05 AM",
      "unread": 1,
      "messages": [
        Message(
          text: "Jangan lupa bawa makanan ya",
          sender: "Dudung",
          avatar: "assets/profilpic/Dudung.jpg",
          time: "11:00",
          isMe: false,
        ),
        Message(
          text: "Iya yang banyak",
          sender: "Nunung",
          avatar: "assets/profilpic/Nunung.jpg",
          time: "11:01",
          isMe: false,
        ),
        Message(
          text: "oke siap",
          sender: "Me",
          avatar: "",
          time: "11:02",
          isMe: true,
        ),
        Message(
          text: "Jangan sampai mas nipon tau ya",
          sender: "Nunung",
          avatar: "assets/profilpic/Nunung.jpg",
          time: "11:03",
          isMe: false,
        ),
      ]
    },
    {
      "name": "Teman Kampus",
      "msg": "Iya sama lagi banyak tugas, gak bisa ikut",
      "time": "Yesterday",
      "unread": 0,
      "messages": [
        Message(
          text: "Ntar malem jadi kumpul ya?",
          sender: "Nipon",
          avatar: "assets/profilpic/Nipon.jpg",
          time: "19:00",
          isMe: false,
        ),
        Message(
          text: "Gak jadi nih, lagi sibuk banget",
          sender: "Dudung",
          avatar: "assets/profilpic/Dudung.jpg",
          time: "19:02",
          isMe: false,
        ),
        Message(
          text: "Iya sama lagi banyak tugas, gak bisa ikut",
          sender: "Me",
          avatar: "",
          time: "19:03",
          isMe: true,
        ),
      ]
    }
  ];

  @override
  Widget build(BuildContext context) {
    bool isDark = Theme.of(context).brightness == Brightness.dark;

    return Column(
      children: [
        SearchBarWidget(isDark: isDark),
        Row(
          children: [
            TabItem(
              title: "Personal",
              isActive: isPersonalActive,
              onTap: () => setState(() => isPersonalActive = true),
            ),
            TabItem(
              title: "Group",
              isActive: !isPersonalActive,
              onTap: () => setState(() => isPersonalActive = false),
            ),
          ],
        ),
        Expanded(
          child: ListView.builder(
            itemCount:
                isPersonalActive ? personalChats.length : groupChats.length,
            itemBuilder: (context, index) {
              final chat =
                  isPersonalActive ? personalChats[index] : groupChats[index];

              final List<Message> messages =
                  List<Message>.from(chat["messages"]);

              return ListTile(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ChatDetailScreen(
                        name: chat["name"],
                        image: isPersonalActive
                            ? chat["img"]
                            : "assets/profilpic/TemanKampus.png",
                        messages: messages,
                      ),
                    ),
                  );
                },
                leading: ChatAvatar(
                  isPersonal: isPersonalActive,
                  chat: chat,
                ),
                title: Text(
                  chat["name"],
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text(
                  chat["msg"],
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                trailing: ChatTrailing(chat: chat),
              );
            },
          ),
        ),
      ],
    );
  }
}
