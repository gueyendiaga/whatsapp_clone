import 'package:flutter/material.dart';

import '../../data/models/chat_model.dart';

class ChatItemWidget extends StatelessWidget {
  final ChatModel chat;
  const ChatItemWidget({super.key, required this.chat});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CircleAvatar(
        child: Text(chat.avatar),
      ),
      title: Text(chat.name),
      subtitle: Text(chat.message),
      trailing: Text(chat.time),
    );
  }
}