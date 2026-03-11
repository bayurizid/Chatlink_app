class Message {
  final String text;
  final String sender;
  final String avatar;
  final String time;
  final bool isMe;

  Message({
    required this.text,
    required this.sender,
    required this.avatar,
    required this.time,
    required this.isMe,
  });

  // Convert Message object ke Map
  Map<String, dynamic> toMap() {
    return {
      'text': text,
      'sender': sender,
      'avatar': avatar,
      'time': time,
      'isMe': isMe,
    };
  }

  // Convert Map ke Message object
  factory Message.fromMap(Map<String, dynamic> map) {
    return Message(
      text: map['text'] ?? '',
      sender: map['sender'] ?? '',
      avatar: map['avatar'] ?? '',
      time: map['time'] ?? '',
      isMe: map['isMe'] ?? false,
    );
  }
}