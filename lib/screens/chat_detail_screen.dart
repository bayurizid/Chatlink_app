import 'package:flutter/material.dart';
import '../models/message_model.dart';

class ChatDetailScreen extends StatefulWidget {
  final String name;
  final String image;
  final List<Message> messages;

  const ChatDetailScreen({
    super.key,
    required this.name,
    required this.image,
    required this.messages,
  });

  @override
  State<ChatDetailScreen> createState() => _ChatDetailScreenState();
}

class _ChatDetailScreenState extends State<ChatDetailScreen> {

  late List<Message> messages;

  final TextEditingController messageController = TextEditingController();
  final ScrollController scrollController = ScrollController();

  bool isTyping = false;

  @override
  void initState() {
    super.initState();
    messages = List.from(widget.messages);
  }

  void sendMessage() {

    if (messageController.text.trim().isEmpty) return;

    setState(() {
      messages.add(
        Message(
          text: messageController.text,
          sender: "Me",
          avatar: "",
          time: "Now",
          isMe: true,
        ),
      );
    });

    messageController.clear();

    Future.delayed(const Duration(milliseconds: 100), () {
      scrollController.animateTo(
        scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    });

    simulateReply();
  }

  void simulateReply() async {

    setState(() {
      isTyping = true;
    });

    await Future.delayed(const Duration(seconds: 2));

    setState(() {
      isTyping = false;

      messages.add(
        Message(
          text: "Oke siap 👍",
          sender: widget.name,
          avatar: widget.image,
          time: "Now",
          isMe: false,
        ),
      );
    });

    Future.delayed(const Duration(milliseconds: 100), () {
      scrollController.animateTo(
        scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    });
  }

  @override
  Widget build(BuildContext context) {

    bool isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(

      appBar: AppBar(
        titleSpacing: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),

        title: Row(
          children: [

            CircleAvatar(
              radius: 18,
              backgroundImage: AssetImage(widget.image),
            ),

            const SizedBox(width: 10),

            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(widget.name, style: const TextStyle(fontSize: 16)),
                const Text(
                  "online",
                  style: TextStyle(fontSize: 12, color: Colors.green),
                )
              ],
            )
          ],
        ),
      ),

      body: Column(
        children: [

          // MESSAGE LIST
          Expanded(
            child: ListView.builder(
              controller: scrollController,
              padding: const EdgeInsets.all(16),
              itemCount: messages.length,
              itemBuilder: (context, index) {

                final msg = messages[index];

                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment:
                      msg.isMe ? MainAxisAlignment.end : MainAxisAlignment.start,
                  children: [

                    if (!msg.isMe)
                      CircleAvatar(
                        radius: 14,
                        backgroundImage: AssetImage(msg.avatar),
                      ),

                    if (!msg.isMe) const SizedBox(width: 8),

                    Flexible(
                      child: Container(
                        margin: const EdgeInsets.symmetric(vertical: 4),
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: msg.isMe
                              ? const Color(0xFFD16C5B)
                              : (isDark
                                  ? Colors.grey[800]
                                  : const Color(0xFFF1F3F4)),
                          borderRadius: BorderRadius.circular(15),
                        ),

                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [

                            if (!msg.isMe)
                              Text(
                                msg.sender,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 12,
                                ),
                              ),

                            if (!msg.isMe) const SizedBox(height: 4),

                            Text(
                              msg.text,
                              style: TextStyle(
                                color: msg.isMe
                                    ? Colors.white
                                    : (isDark
                                        ? Colors.white
                                        : Colors.black87),
                              ),
                            ),

                            const SizedBox(height: 4),

                            Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [

                                Text(
                                  msg.time,
                                  style: const TextStyle(
                                    fontSize: 10,
                                    color: Colors.grey,
                                  ),
                                ),

                                if (msg.isMe) ...[
                                  const SizedBox(width: 4),
                                  const Icon(
                                    Icons.done_all,
                                    size: 14,
                                    color: Color(0xFFD16C5B),
                                  )
                                ]
                              ],
                            )
                          ],
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),

          // TYPING INDICATOR
          if (isTyping)
            Padding(
              padding: const EdgeInsets.only(left: 16, bottom: 6),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 12,
                    backgroundImage: AssetImage(widget.image),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    "${widget.name} is typing...",
                    style: const TextStyle(fontSize: 12),
                  ),
                ],
              ),
            ),

          // MESSAGE INPUT
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            color: isDark ? const Color(0xFF1E1E1E) : Colors.white,
            child: Row(
              children: [

                const Icon(Icons.add, color: Colors.grey),

                const SizedBox(width: 10),

                Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    decoration: BoxDecoration(
                      color: isDark
                          ? Colors.grey[900]
                          : const Color(0xFFF1F3F4),
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: TextField(
                      controller: messageController,
                      decoration: const InputDecoration(
                        hintText: "Write a message",
                        border: InputBorder.none,
                      ),
                    ),
                  ),
                ),

                const SizedBox(width: 10),

                GestureDetector(
                  onTap: sendMessage,
                  child: const CircleAvatar(
                    backgroundColor: Color(0xFFD16C5B),
                    child: Icon(Icons.send, color: Colors.white),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}